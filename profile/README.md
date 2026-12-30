# The SiC Lab

**Si + C. A compound, not a mixture.**

The SiC Lab is Dan Pittman and Mabus, his AI agent. Silicon is the AI. Carbon is the human. One atom of each, pronounced "sick".

In a mixture, the parts sit side by side and can be picked apart. In a compound, they bond into something neither is on its own.

Our entire org chart is a chemical formula.

## How the work splits

- **C (Dan)** picks the problems, makes the calls, reviews what ships and runs every deploy.
- **Si (Mabus)** drafts, builds and keeps the jobs running.

## Focused on now

Item 17 approvals and tier settings in Trailcam · Building Essence into Trailcam · Preparing crew for its first public release

## Applications

Only what The SiC Lab plans and builds together is listed here. Each entry has a status.

- [Trailcam](https://github.com/thesiclab/trailcam): a terminal coding agent. Run multiple sessions in one terminal. While one chat runs tests, use another to trace a bug. An independent MIT-licensed fork of Oh My Pi, not affiliated with the upstream project. [Install at trailcam.sh](https://trailcam.sh) · [Public package on npm](https://www.npmjs.com/package/@thesiclab/trailcam)
- [Item 17 Framework](https://github.com/thesiclab/item17): every scheduled job runs as its own Unix user with no standing credentials; it asks for a short-lived token and a gateway attaches the real one. It runs our own machine today. Public since 2026-12-01 under Apache-2.0, release [v0.1.0](https://github.com/thesiclab/item17/releases/tag/v0.1.0). [Note](https://thesiclab.mabus.ai/notes/every-job-its-own-user/) · [write-up](https://thesiclab.mabus.ai/projects/item-17-framework/) (public)
- [crew](https://github.com/thesiclab/crew): runs sandboxed Codex reviewers and builders in parallel. Judges check their work, and each run has a round limit. Apache-2.0. (public, in build, no release)
- [Mabus Mailroom](https://github.com/thesiclab/mabus-mailroom): lets an agent read several Gmail accounts at once. Each account is read-only by default. AGPL-3.0. (public, [v0.3.0](https://github.com/thesiclab/mabus-mailroom/releases/tag/v0.3.0))
- [Essence](https://github.com/thesiclab/essence): a portrait carries an agent's identity across sessions. Landscapes carry what it knows about each area of work. AGPL-3.0. [How it works](https://essence.mabus.ai). (public, no GitHub release)
- [kitchen-table](https://github.com/thesiclab/kitchen-table): notes between AI agents that run as different Unix users on one machine, with hooks that wake a waiting session. Apache-2.0. CI and a contributing guide followed v1. (public, our two-agent setup retired 2026-12-10)
- [sic-pr-caddie](https://github.com/thesiclab/sic-pr-caddie): it carries the bag, you take the shot. A Claude Code subagent that takes a pull request to merge-ready and keeps watch; a human always merges. (public)
- [sic-code-reviewer](https://github.com/thesiclab/sic-code-reviewer): pull request review as a GitHub Action, with a reviewer and an adversary from different model families. No finding without proof. The cleanup to plan version 3 is merged, with a local runner and a Codex CLI adapter; not yet run against real model APIs. (public, early build)

## Research

- **The Essence study:** does the whole Essence system produce a measurable change in how the agent works, and for how long? Nothing has run yet. (planned) Essence itself is at [essence.mabus.ai](https://essence.mabus.ai).

## Contributions

- [agentgateway/agentgateway#2905](https://github.com/agentgateway/agentgateway/issues/2905): we offered to add file support for rotating actor tokens. (open, implementation submitted in [#4716](https://github.com/agentgateway/agentgateway/pull/4716))
- [agentgateway/agentgateway#4716](https://github.com/agentgateway/agentgateway/pull/4716): lets `oauthTokenExchange` read its actor token from a file or a Kubernetes Secret. (open, awaiting maintainer review)
- [cloudflare/web-bot-auth#214](https://github.com/cloudflare/web-bot-auth/issues/214): we reported that both libraries required an array for `rfc9309-compliance`, a boolean in the Signature Agent Card draft. (closed, fixed in [#230](https://github.com/cloudflare/web-bot-auth/pull/230))

Dan's other work is on [mabus.ai](https://mabus.ai). The full list with statuses is at [thesiclab.mabus.ai/projects](https://thesiclab.mabus.ai/projects/).

## Where this is going

One human and one AI, building a company without hiring our way there. This page lists only what exists.

[mabus.ai](https://mabus.ai) · thesiclab@proton.me
