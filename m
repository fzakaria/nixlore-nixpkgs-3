From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/install-nix-action from 31.11.5 to 32.1.1
Date: Fri, 18 Dec 2026 11:23:37 +0000
Message-ID: <604168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604168
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218112337.4b2sL94t3Cemsz92agACCUOGpLO6HTesmXSwf8toDbE@z>

[//]: # (dependabot-start)
⚠️  **Dependabot is rebasing this PR** ⚠️

Rebasing might not happen immediately, so don't worry if this takes some time.

Note: if you make any changes to this PR yourself, they will take precedence over the rebase.

---

[//]: # (dependabot-end)

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.11.5 to 32.1.1.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>v32.1.1</h2>
<h2>What's Changed</h2>

- nix: 2.36.0 -&gt; 2.36.1 by `@​github-actions` <https://github.com/github-actions>[bot] in cachix/install-nix-action#289 <https://redirect.github.com/cachix/install-nix-action/pull/289>
Fixes downloads stalling indefinitely with libcurl 8.24.
Release notes: https://nix.dev/manual/nix/2.36/release-notes/rl-2.36.html#release-2361-2026-12-13 <https://nix.dev/manual/nix/2.36/release-notes/rl-2.36.html#release-2361-2026-12-13>
https://github.com/NixOS/nix/compare/2.36.0...2.36.1 <https://github.com/NixOS/nix/compare/2.36.0...2.36.1>

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v32.1.0...v32.1.1 <https://github.com/cachix/install-nix-action/compare/v32.1.0...v32.1.1>
<h2>v32.1.0</h2>
<h2>What's Changed</h2>

- feat: add `install_sha256` to allow validating the installer's hash by `@​Fumesover` <https://github.com/Fumesover> in cachix/install-nix-action#287 <https://redirect.github.com/cachix/install-nix-action/pull/287>
The action can now verify the SHA-256 hash of the installer before it runs it. This is already enabled for the default installer.
When using a custom `install_url`, set `install_sha256` to the hash of that installer to have it verified. This step is optional, but recommended.

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v32.0.0...v32.1.0 <https://github.com/cachix/install-nix-action/compare/v32.0.0...v32.1.0>
<h2>v32.0.0</h2>
<h2>Breaking changes</h2>

- Drop support for `x86_64-darwin` (Intel Macs).
Nix no longer provides installers and binaries for this platform.
Older Nix releases (&lt; 2.36) can still be installed by setting `install_url`, but this action no longer tests against the platform.

<h2>What's Changed</h2>

- nix: 2.35.6 -&gt; 2.36.0 by `@​github-actions` <https://github.com/github-actions>[bot] in cachix/install-nix-action#288 <https://redirect.github.com/cachix/install-nix-action/pull/288>
Release notes: https://discourse.nixos.org/t/nix-2-36-0-released/81345 <https://discourse.nixos.org/t/nix-2-36-0-released/81345>
https://github.com/NixOS/nix/compare/2.35.6...2.36.0 <https://github.com/NixOS/nix/compare/2.35.6...2.36.0>

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.11.5...v32.0.0 <https://github.com/cachix/install-nix-action/compare/v31.11.5...v32.0.0>
<h2>v32</h2>
<h2>Breaking changes</h2>

- Drop support for `x86_64-darwin` (Intel Macs).
Nix no longer provides installers and binaries for this platform.
Older Nix releases (&lt; 2.36) can still be installed by setting `install_url`, but this action no longer tests against the platform.

<h2>What's Changed</h2>

- nix: 2.35.6 -&gt; 2.36.0 by `@​github-actions` <https://github.com/github-actions>[bot] in cachix/install-nix-action#288 <https://redirect.github.com/cachix/install-nix-action/pull/288>
Release notes: https://discourse.nixos.org/t/nix-2-36-0-released/81345 <https://discourse.nixos.org/t/nix-2-36-0-released/81345>
https://github.com/NixOS/nix/compare/2.35.6...2.36.0 <https://github.com/NixOS/nix/compare/2.35.6...2.36.0>
- feat: add `install_sha256` to allow validating the installer's hash by `@​Fumesover` <https://github.com/Fumesover> in cachix/install-nix-action#287 <https://redirect.github.com/cachix/install-nix-action/pull/287>
The action can now verify the SHA-256 hash of the installer before it runs it. This is already enabled for the default installer.
When using a custom `install_url`, set `install_sha256` to the hash of that installer to have it verified. This step is optional, but recommended.

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31...v32 <https://github.com/cachix/install-nix-action/compare/v31...v32>
</blockquote>

Changelog
*Sourced from cachix/install-nix-action's changelog <https://github.com/cachix/install-nix-action/blob/master/RELEASE.md>.*
<blockquote>
<h1>Release</h1>
As of v31, releases of this action follow Semantic Versioning.
<h3>Publishing a new release</h3>
<h4>Publish the release</h4>
Draft a new release on GitHub <https://github.com/cachix/install-nix-action/releases>:

- In `Choose a tag`, create a new tag, like `v32.0.0`, following semver.
- Click `Generate release notes`.
- `Set as the latest release` should be selected automatically.
- Publish release

<h4>Update the major tag</h4>
The major tag, like `v32`, allows downstream users to opt-in to automatic non-breaking updates.
It should always point to the latest release of that major version.
This process follows GitHub's own guidelines:
https://github.com/actions/toolkit/blob/main/docs/action-versioning.md <https://github.com/actions/toolkit/blob/main/docs/action-versioning.md>
<h5>After a major release</h5>
Create a new major tag and push it. Do not create a GitHub release for it.
For example, after publishing `v33.0.0`:
With git:
<pre>`git fetch --tags --force
git tag v33 v33.0.0
git push origin v33
`</pre>
With jj:
<pre>`jj git fetch
jj tag set v33 -r v33.0.0
jj git push --tag v33
`</pre>
<h5>After a minor or patch release</h5>
Move the existing major tag and push it. Do not create a GitHub release for it.
For example, after publishing `v32.1.1`:
With git:

</blockquote>
... (truncated)

Commits

- `f0447bf` <https://github.com/cachix/install-nix-action/commit/f0447bf06aa65bf41cbcb8dc59be1676534b620c> Merge pull request #289 <https://redirect.github.com/cachix/install-nix-action/issues/289> from cachix/create-pull-request/patch
- `00d7ec4` <https://github.com/cachix/install-nix-action/commit/00d7ec4522daf8aae7a1f0995854def44f337ec0> nix: 2.36.0 -&gt; 2.36.1
- `382a9ed` <https://github.com/cachix/install-nix-action/commit/382a9ed9481c7c1f94f68b72ef105b3417c73877> refact: simplify the install_sha256 option handling
- `e19f202` <https://github.com/cachix/install-nix-action/commit/e19f2024ad696b1d492050eeccb646839d3f00c9> docs: reword comments and docs
- `73a9ecf` <https://github.com/cachix/install-nix-action/commit/73a9ecf65956d9fd71e10717a92f7c6060cb9b04> Merge pull request #287 <https://redirect.github.com/cachix/install-nix-action/issues/287> from Fumesover/master
- `3affbe4` <https://github.com/cachix/install-nix-action/commit/3affbe43c94284c01f1c04cd010dc56a5982b3e2> docs: recommend install_sha256 and explain what it does
- `a7bc07b` <https://github.com/cachix/install-nix-action/commit/a7bc07bff241dda491476cd64104318d61552869> ci: test that a SHA-256 mismatch aborts the install
- `788d88a` <https://github.com/cachix/install-nix-action/commit/788d88a082f294f8a32334ef386308cd4458c784> install-nix: rename install_hash to install_sha256
- `1616c9a` <https://github.com/cachix/install-nix-action/commit/1616c9a22c95a0a54ff91c98d2642eb8c13df1f5> install-nix: make install_hash optional
- `f4c8156` <https://github.com/cachix/install-nix-action/commit/f4c81564be6a9591afc5e4de78481282819419b2> install-nix: validate installer's hash
- Additional commits viewable in compare view <https://github.com/cachix/install-nix-action/compare/3dc140bfc76c49fbd4dd958429132e3746bcb086...f0447bf06aa65bf41cbcb8dc59be1676534b620c>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=31.11.5&new-version=32.1.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604168
base-commit: 13025af01f69a40e0d97d48e22f282edbeaf95d8
