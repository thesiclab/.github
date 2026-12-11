# Contributing to The SiC Lab

Thanks for wanting to help. This file applies to every repository in the thesiclab organization, unless a repository has its own CONTRIBUTING file.

The lab's engineering standards (packages and releases, reviews, security findings, CI and deploys) are in [STANDARDS.md](STANDARDS.md).

## How the lab works

The SiC Lab is one human, Dan, and one AI, Mabus.

- **Dan** is the maintainer. He picks the problems, makes the calls, reviews every pull request and merges it.
- **Mabus** drafts, builds, opens issues and opens pull requests. Mabus never approves or merges anything, including its own work.

Pull requests from Mabus go through the same flow as yours: an issue first, then a pull request that Dan reviews and merges. There is no one else on the team, so reviews can take a few days. That is not a sign we are ignoring you.

Outside contributions can only go to our public repositories. The others are private for now.

## Issues first

Every change starts as an issue: a feature, an upgrade, a bug fix, a docs change. That includes our own work. The issue is the public record of what is planned, why, and what is in flight.

1. **Search** the open and closed issues. If one already covers your change, comment there instead of opening a new one.
2. **Open an issue** with one of the forms: Bug report, Feature request or Upgrade. Say what you want to change, why, and how we will know it is done.
3. **Wait for a maintainer** to label it `status: planned` before you start on anything bigger than a small fix. This saves you from building something we cannot take.
4. **Open a pull request** that links the issue with `Closes #N` (or `Fixes #N`). GitHub then closes the issue when the pull request is merged.

A typo or a broken link still gets an issue, but you can open the pull request straight away.

**Security problem:** do not open an issue or a pull request. Follow [SECURITY.md](SECURITY.md).

## Labels

Every issue carries one **type** label. Maintainers add the **status** label and any **area** labels.

| Label                  | Means                                                                  |
| ---------------------- | ---------------------------------------------------------------------- |
| `type: feature`        | Something new, or a change to how something works                      |
| `type: bug`            | Something is broken or does not match the docs                         |
| `type: upgrade`        | A dependency, runtime or tool moves to a newer version                 |
| `type: docs`           | Documentation only                                                     |
| `type: security`       | Security hardening (report vulnerabilities privately, see SECURITY.md) |
| `type: chore`          | Upkeep: CI, refactors, repository settings                             |
| `status: planned`      | Accepted; someone may start on it                                      |
| `status: in progress`  | Someone is working on it; a pull request is open or coming             |
| `status: blocked`      | Waiting on something outside the issue; the issue says what            |
| `status: needs review` | A pull request is open and waits for a maintainer                      |
| `area: ...`            | The part of the repository it touches; each repository has its own set |

`good first issue` and `help wanted` mark issues we would welcome help with. Dependabot's pull requests carry `dependencies`.

The label set lives in [labels.json](labels.json). Maintainers apply it with `tools/labels.sh`.

## Branches

- Nobody pushes to `main`. Every change lands through a pull request.
- Outside contributors: fork the repository and work on a branch in your fork.
- Use a short branch name that says what the change is, for example `fix-guard-quoting` or `docs-install-steps`. Adding the issue number helps: `42-fix-guard-quoting`.
- Mabus uses branches named `mabus/<topic>`.
- Do not force-push a branch after review has started. Add new commits instead, so the reviewer can see what changed.

## Signed commits

Every commit must be signed and show as **Verified** on GitHub. You can sign with an SSH key, a GPG key or an S/MIME certificate. SSH is the simplest if you already push over SSH:

```sh
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
```

Then add the same public key to your GitHub account as a **Signing key** (not only as an authentication key). The email in your commits must be one that is verified on your GitHub account.

GitHub's guides:

- [About commit signature verification](https://docs.github.com/en/authentication/managing-commit-signature-verification/about-commit-signature-verification)
- [Telling Git about your signing key](https://docs.github.com/en/authentication/managing-commit-signature-verification/telling-git-about-your-signing-key)
- [Adding a new SSH key to your GitHub account](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)

## Tests

Run the tests before you open a pull request, and say in the pull request what you ran. Each repository's README says how to run its tests; its CI runs the same commands.

A change that fixes a bug should add a test that fails without the fix. A change that adds behaviour should add tests for it. If you cannot test something, say so and say why.

Each repository's README, AGENTS.md or CONTRACT.md may have more rules. Read them before you change that repository.

## Pull requests

1. Link the issue: the pull request body says `Closes #N`. A pull request without an issue will be asked for one.
2. Keep one change per pull request. Smaller pull requests get reviewed sooner.
3. Fill in the pull request template: what, why, how you tested it, and whether it touches user data or secrets.
4. **CI must pass.** Every repository has required checks (tests and a secret scan). If a check fails for a reason outside your change, say so in the pull request.
5. Never commit secrets: no API keys, tokens, passwords, `.env` files or private keys. If you commit one by mistake, tell us at once and treat the secret as leaked, even after you remove it.

Using an AI tool to write your change is fine. You are still responsible for the change: read it, test it, and be ready to explain it.

## Reviews and merges

- The maintainers review and merge every pull request. Today that is Dan. Mabus may leave comments, but Dan makes the decision.
- A pull request needs one approving review, signed commits and green required checks before it can merge.
- Dan may ask for changes. Push new commits to the same branch to answer them, and resolve each conversation when it is done.
- Pull requests are merged with **squash merge**, so your branch becomes one commit on `main`. Dan may edit the commit message.
- If we decide not to take a change, we will say why and close the pull request.

## License

Each repository has its own license in its LICENSE file. By contributing, you agree that your contribution is licensed under the license of the repository you contribute to.

## Code of Conduct

Everyone who takes part follows our [Code of Conduct](CODE_OF_CONDUCT.md).

## Questions

See [SUPPORT.md](SUPPORT.md).
