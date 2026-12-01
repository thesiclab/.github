#!/usr/bin/env bash
# labels.sh: make a repository's issue labels match labels.json. Idempotent: run it as often as you like.
#
# Usage:
#   tools/labels.sh [--yes] [--org ORG] [--file FILE] REPO [REPO ...]
#   tools/labels.sh [--yes] [--org ORG] [--file FILE] --all     every repository named under "repos" in the file
#
# For each repository it applies the "common" labels plus that repository's own list:
#   - a missing label is created;
#   - a label whose colour or description differs is updated;
#   - a missing label with an existing old name (one of its "aliases") is renamed, so its issues keep it;
#   - nothing is ever deleted. Labels not in the file are listed as "kept" and left alone.
# It prints the whole plan first and asks y/N; --yes skips the question (for scripts).
#
# Needs: gh (logged in, or GH_TOKEN set, with permission to manage labels on the repositories) and jq.
set -euo pipefail

ORG="thesiclab"
FILE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/labels.json"
YES=0
ALL=0
REPOS=()

usage() { sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'; exit "${1:-0}"; }

while [ $# -gt 0 ]; do
  case "$1" in
    --yes) YES=1 ;;
    --all) ALL=1 ;;
    --org) ORG="${2:?--org needs a value}"; shift ;;
    --file) FILE="${2:?--file needs a value}"; shift ;;
    -h|--help) usage 0 ;;
    -*) echo "labels.sh: unknown option $1" >&2; usage 2 ;;
    *) REPOS+=("$1") ;;
  esac
  shift
done

command -v gh >/dev/null || { echo "labels.sh: gh is not installed" >&2; exit 2; }
command -v jq >/dev/null || { echo "labels.sh: jq is not installed" >&2; exit 2; }
[ -f "$FILE" ] || { echo "labels.sh: $FILE not found" >&2; exit 2; }
jq -e '.common and .repos' "$FILE" >/dev/null || { echo "labels.sh: $FILE needs 'common' and 'repos'" >&2; exit 2; }

if [ "$ALL" = 1 ]; then
  mapfile -t REPOS < <(jq -r '.repos | keys[]' "$FILE")
fi
[ "${#REPOS[@]}" -gt 0 ] || { echo "labels.sh: name at least one repository, or --all" >&2; usage 2; }

uri() { jq -rn --arg s "$1" '$s|@uri'; }

# Each plan line is tab separated: ACTION REPO NAME COLOR DESCRIPTION OLDNAME
PLAN="$(mktemp)"
trap 'rm -f "$PLAN"' EXIT

for repo in "${REPOS[@]}"; do
  echo "== $ORG/$repo"
  have="$(gh api --paginate "repos/$ORG/$repo/labels?per_page=100" --jq '.[] | {name, color, description}' | jq -s '.')"
  want="$(jq --arg r "$repo" '[.common[]] + (.repos[$r] // [])' "$FILE")"
  if [ "$(jq --arg r "$repo" '.repos | has($r)' "$FILE")" != "true" ]; then
    echo "   note: $repo has no area labels in $(basename "$FILE"); applying the common set only"
  fi
  n="$(jq 'length' <<<"$want")"
  for ((i = 0; i < n; i++)); do
    w="$(jq -c ".[$i]" <<<"$want")"
    name="$(jq -r '.name' <<<"$w")"
    color="$(jq -r '.color' <<<"$w")"
    desc="$(jq -r '.description' <<<"$w")"
    cur="$(jq -c --arg n "$name" '[.[] | select((.name | ascii_downcase) == ($n | ascii_downcase))][0] // empty' <<<"$have")"
    if [ -n "$cur" ]; then
      if [ "$(jq -r '.color' <<<"$cur")" = "$color" ] && [ "$(jq -r '.description // ""' <<<"$cur")" = "$desc" ] \
         && [ "$(jq -r '.name' <<<"$cur")" = "$name" ]; then
        echo "   ok      $name"
      else
        echo "   update  $name"
        printf 'update\t%s\t%s\t%s\t%s\t%s\n' "$repo" "$name" "$color" "$desc" "$(jq -r '.name' <<<"$cur")" >>"$PLAN"
      fi
      continue
    fi
    old=""
    while IFS= read -r a; do
      [ -n "$a" ] || continue
      hit="$(jq -r --arg a "$a" '[.[] | select((.name | ascii_downcase) == ($a | ascii_downcase))][0].name // empty' <<<"$have")"
      # An alias already claimed by an earlier rename in this run stays put.
      if [ -n "$hit" ] && ! cut -f2,6 "$PLAN" | grep -qxF "$repo"$'\t'"$hit"; then old="$hit"; break; fi
    done < <(jq -r '.aliases // [] | .[]' <<<"$w")
    if [ -n "$old" ]; then
      echo "   rename  $old -> $name"
      printf 'rename\t%s\t%s\t%s\t%s\t%s\n' "$repo" "$name" "$color" "$desc" "$old" >>"$PLAN"
    else
      echo "   create  $name"
      printf 'create\t%s\t%s\t%s\t%s\t\n' "$repo" "$name" "$color" "$desc" >>"$PLAN"
    fi
  done
  # Labels that stay as they are (not in the file and not about to be renamed).
  jq -r '.[].name' <<<"$have" | while IFS= read -r h; do
    if ! jq -e --arg h "$h" 'any(.[]; (.name | ascii_downcase) == ($h | ascii_downcase))' <<<"$want" >/dev/null \
       && ! cut -f2,6 "$PLAN" | grep -qxF "$repo"$'\t'"$h"; then
      echo "   kept    $h (not in the file; left alone)"
    fi
  done
done

changes="$(wc -l <"$PLAN" | tr -d ' ')"
echo
if [ "$changes" = 0 ]; then
  echo "Nothing to change."
  exit 0
fi
echo "$changes change(s) planned."
if [ "$YES" != 1 ]; then
  read -r -p "Apply them? [y/N] " answer
  case "$answer" in y|Y|yes|YES) ;; *) echo "Nothing changed."; exit 1 ;; esac
fi

done_n=0
while IFS=$'\t' read -r action repo name color desc old; do
  case "$action" in
    create)
      gh api -X POST "repos/$ORG/$repo/labels" -f name="$name" -f color="$color" -f description="$desc" >/dev/null ;;
    update)
      gh api -X PATCH "repos/$ORG/$repo/labels/$(uri "$old")" -f new_name="$name" -f color="$color" -f description="$desc" >/dev/null ;;
    rename)
      gh api -X PATCH "repos/$ORG/$repo/labels/$(uri "$old")" -f new_name="$name" -f color="$color" -f description="$desc" >/dev/null ;;
  esac
  done_n=$((done_n + 1))
  echo "   done    $action $repo: ${old:+$old -> }$name"
done <"$PLAN"
echo "$done_n change(s) applied. Run again: it should say Nothing to change."
