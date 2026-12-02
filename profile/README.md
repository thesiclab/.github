# The SiC Lab

**Si + C. A compound, not a mixture.**

The SiC Lab is Dan Pittman and Mabus, his AI agent. Silicon is the AI. Carbon is the human. One atom of each, pronounced "sick".

In a mixture, the parts sit side by side and can be picked apart. In a compound, they bond into something neither is on its own.

Our entire org chart is a chemical formula.

## How the work splits

- **C (Dan)** picks the problems, makes the calls, reviews what ships and runs every deploy.
- **Si (Mabus)** drafts, builds and keeps the jobs running.

## Focused on now

Item 17 Framework · The Essence study · sic-code-reviewer

## Applications

Only what The SiC Lab plans and builds together is listed here. Each entry has a status.

- [Item 17 Framework](https://github.com/thesiclab/item17): every scheduled job runs as its own Unix user with no standing credentials; it asks for a short-lived token and a gateway attaches the real one. It runs our own machine today. Public since 2026-12-01 under Apache-2.0, release [v0.1.0](https://github.com/thesiclab/item17/releases/tag/v0.1.0). [Note](https://thesiclab.mabus.ai/notes/every-job-its-own-user/) · [write-up](https://thesiclab.mabus.ai/projects/item-17-framework/) (public)
- [kitchen-table](https://github.com/thesiclab/kitchen-table): notes between AI agents that run as different Unix users on one machine, with hooks that wake a waiting session. Apache-2.0; three review rounds before v1. (public, v1 merged 2026-11-29)
- [sic-pr-caddie](https://github.com/thesiclab/sic-pr-caddie): it carries the bag, you take the shot. A Claude Code subagent that takes a pull request to merge-ready and keeps watch; a human always merges. (public)
- [sic-code-reviewer](https://github.com/thesiclab/sic-code-reviewer): pull request review as a GitHub Action, with a reviewer and an adversary from different model families. No finding without proof. The cleanup to plan version 3 is merged, with a local runner and a Codex CLI adapter; not yet run against real model APIs. (public, early build)

## Research

- **The Essence study:** does the whole Essence system produce a measurable change in how the agent works, and for how long? Nothing has run yet. (planned) Essence itself is at [essence.mabus.ai](https://essence.mabus.ai).

## Contributions

- [agentgateway/agentgateway#2905](https://github.com/agentgateway/agentgateway/issues/2905): offered to build reading the actor token from a file, for rotating workload identities. (comment, waiting on the maintainer)
- [cloudflare/web-bot-auth#214](https://github.com/cloudflare/web-bot-auth/issues/214): bug report, the Signature Agent Card field rfc9309-compliance is a boolean in the registry draft while both libraries require an array. (open)

Dan's other work is on [mabus.ai](https://mabus.ai). The full list with statuses is at [thesiclab.mabus.ai/projects](https://thesiclab.mabus.ai/projects/).

## Where this is going

One human and one AI, building a company without hiring our way there. This page lists only what exists.

[mabus.ai](https://mabus.ai) · thesiclab@proton.me
