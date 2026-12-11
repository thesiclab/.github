# Engineering standards

These standards apply to every repository in the thesiclab organization, unless a repository has its own STANDARDS file. They cover how we publish packages, review builds, handle security findings, run CI and deploy. [CONTRIBUTING.md](CONTRIBUTING.md) covers issues, branches, commits and pull requests.

## Packages and releases

### Names

- Every lab package publishes to npm as `@thesiclab/<name>`.
- The command a package installs keeps a short name, for example `trailcam`.
- A package that moves to the `@thesiclab` scope keeps its old unscoped name on npm. The maintainer deprecates the old name with a "moved to" message. Nobody unpublishes it.

To deprecate an old name, run:

```sh
npm deprecate <old-name> "Moved to @thesiclab/<name>"
```

npm's guide: [npm deprecate](https://docs.npmjs.com/cli/commands/npm-deprecate).

### Descriptions

The `description` in `package.json` is written in the lab's own words. It never copies an upstream project's wording. [@thesiclab/essence](https://www.npmjs.com/package/@thesiclab/essence) is the model.

### Publishing

- Every release publishes from the repository's release workflow, through npm trusted publishing (OIDC).
- Every release carries a provenance statement.
- No repository stores a long-lived npm token.
- Every package publishes to npm from one GitHub environment named `npm-release`.
- The `npm-release` environment allows only the ref the release workflow runs from. A manual run uses `main`. A release event uses `v*` tags.

npm's guides: [Trusted publishing](https://docs.npmjs.com/trusted-publishers) and [Generating provenance statements](https://docs.npmjs.com/generating-provenance-statements).

### Verifying a release

After the release workflow finishes, the maintainer checks the published version:

1. Run `npm view @thesiclab/<name>@<version> version dist.integrity dist.attestations`.
2. Check that the output shows the expected version, an integrity hash and attestations.
3. In a new empty folder, run `npm install @thesiclab/<name>@<version>`.
4. Run the installed command once and check that it starts.

A release is done when all 4 steps pass.

### Merge order

A pull request that points users at something not yet published waits until it exists. Examples: install steps for a version not yet on npm, or a link to a page not yet live. The pull request merges after the release or the page is out.

## Reviews

These rules cover the review a build gets before it is ready to merge. The maintainer's approval in [CONTRIBUTING.md](CONTRIBUTING.md#reviews-and-merges) still applies to every pull request.

- A build gets 1 review round.
- The author fixes the findings that matter, then the change ships.
- When a second review round runs, its findings become labelled issues. They never block shipping.
- Small docs, config and formatting changes get no review round. CI must still pass.

## Security findings

A security finding never goes in a public issue. Where it goes depends on the code it affects:

- **Code in a private repository:** the finder opens an issue in that repository, labelled `type: security`.
- **Code in a public repository:** the finder opens a draft repository security advisory. A draft advisory stays private until a maintainer publishes it. The finder links the advisory from a tracking issue in a private repository, labelled `type: security`.

GitHub's guide: [Creating a repository security advisory](https://docs.github.com/en/code-security/security-advisories/working-with-repository-security-advisories/creating-a-repository-security-advisory).

Outside reporters follow [SECURITY.md](SECURITY.md).

## CI

- Every repository except `.github` runs CI on every pull request.
- That CI runs the tests and a secret scan. The org's [workflow templates](workflow-templates/) provide both.
- A new repository adds CI in its first pull request.
- In a Bun repository, `bun check` (lint, format and types) passes on `main`. CI runs `bun check` on every pull request, so `main` cannot drift.

## Deploys

### Cloudflare

- Every Cloudflare deploy uses the one Cloudflare API token held by the lab's credential gateway.
- Nobody creates a Cloudflare token for one project or one task.
- Deploys use the Workers versions API. The previous version stays available for rollback.

To deploy a Worker:

1. Record the version id that is live now.
2. Upload the new version.
3. Deploy the new version to 100% of traffic.
4. Check that the Worker answers as expected.

If the new version fails, deploy the recorded version id to 100% of traffic.

Cloudflare's guides: [Versions and deployments](https://developers.cloudflare.com/workers/versions-and-deployments/) and [Rollbacks](https://developers.cloudflare.com/workers/versions-and-deployments/rollbacks/).
