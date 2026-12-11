From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/cachix-action from ae1cbf444b9889291590b7d87f4b676406df16aa to db925c3132f7fabf33e4c53b1da69595cfb2405a
Date: Fri, 11 Dec 2026 11:23:29 +0000
Message-ID: <600736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600736
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211112329.wbxZLld0m2gV6zLRzuGNllWtOWaUdJAKBlcDySXXsOU@z>

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from ae1cbf444b9889291590b7d87f4b676406df16aa to db925c3132f7fabf33e4c53b1da69595cfb2405a.

Changelog
*Sourced from cachix/cachix-action's changelog <https://github.com/cachix/cachix-action/blob/master/RELEASE.md>.*
<blockquote>
<h1>Release</h1>
Bump the major version for breaking changes, the minor version for new features, and the patch version for fixes.
A change to the default Cachix CLI version in `cachix-version.json` bumps the same part of the version as the CLI change.
For example, a CLI update from 1.15.0 to 1.16.0 is a minor release of the action.

- Create and push a tag for the new release:
<pre lang="console">`git tag -a v18.0.0 -m v18.0.0
git push origin v18.0.0
`</pre>
- Wait for CI to pass.
- Create a release <https://github.com/cachix/cachix-action/releases/new> for the new tag.
- Move the major version tag to the new release:
<pre lang="console">`git tag -fa v18 -m v18 v18.0.0^{}
git push origin v18 --force
`</pre>

</blockquote>

Commits

- `db925c3` <https://github.com/cachix/cachix-action/commit/db925c3132f7fabf33e4c53b1da69595cfb2405a> Update references to v18
- `982fc1d` <https://github.com/cachix/cachix-action/commit/982fc1dcbd6f7b2fc2fffb14df5755bd482f4a1d> ci: release with semver tags and a moving major tag
- `e13596b` <https://github.com/cachix/cachix-action/commit/e13596b6982e70e9c09a45bf273e9ca6a13040f6> test: fetch nixpkgs with fetchTree
- `ce46f1a` <https://github.com/cachix/cachix-action/commit/ce46f1ac6ecec035f7b25b96f111b996c9420ed7> chore: bump nixpkgs to 26.11 and update npm packages
- `2f0c011` <https://github.com/cachix/cachix-action/commit/2f0c0118cc8f4fd0b7432f2e60121824a37c7898> Merge pull request #234 <https://redirect.github.com/cachix/cachix-action/issues/234> from cachix/feat-ci-test-groups
- `8fb5951` <https://github.com/cachix/cachix-action/commit/8fb5951936d0036dc5556fcdf812ccb5bd2e473c> Merge pull request #233 <https://redirect.github.com/cachix/cachix-action/issues/233> from cachix/feat-latest-version
- `5b4ef85` <https://github.com/cachix/cachix-action/commit/5b4ef854f5e69308b42677ebf3062e308ec66005> ci: split tests into installation, behavior, and Nix compatibility workflows
- `b4ae758` <https://github.com/cachix/cachix-action/commit/b4ae7584bfc342fcafce6822702853ab0dbf4cca> feat: add `latest` option to `cachixVersion`
- `4a9c968` <https://github.com/cachix/cachix-action/commit/4a9c9681c090d0e1cc63cb9d435b332282b841e0> Merge pull request #232 <https://redirect.github.com/cachix/cachix-action/issues/232> from cachix/feat-host
- `f35c1af` <https://github.com/cachix/cachix-action/commit/f35c1aff24dfd86f4922412f321f136d07961a17> feat: add `host` input for connecting to a custom cachix server
- Additional commits viewable in compare view <https://github.com/cachix/cachix-action/compare/ae1cbf444b9889291590b7d87f4b676406df16aa...db925c3132f7fabf33e4c53b1da69595cfb2405a>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600736
base-commit: 2b88390b657598e9995d896b097da0109dfa46a6
