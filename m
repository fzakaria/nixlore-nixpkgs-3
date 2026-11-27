From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/install-nix-action from 31.11.5 to 32.1.0
Date: Fri, 27 Nov 2026 11:24:36 +0000
Message-ID: <594065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594065
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127112436.zMa_skUL8NH4tjife4IJ-KI97eHPwkhHM3czPl3-5zs@z>

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.11.5 to 32.1.0.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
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

Commits

- `382a9ed` <https://github.com/cachix/install-nix-action/commit/382a9ed9481c7c1f94f68b72ef105b3417c73877> refact: simplify the install_sha256 option handling
- `e19f202` <https://github.com/cachix/install-nix-action/commit/e19f2024ad696b1d492050eeccb646839d3f00c9> docs: reword comments and docs
- `73a9ecf` <https://github.com/cachix/install-nix-action/commit/73a9ecf65956d9fd71e10717a92f7c6060cb9b04> Merge pull request #287 <https://redirect.github.com/cachix/install-nix-action/issues/287> from Fumesover/master
- `3affbe4` <https://github.com/cachix/install-nix-action/commit/3affbe43c94284c01f1c04cd010dc56a5982b3e2> docs: recommend install_sha256 and explain what it does
- `a7bc07b` <https://github.com/cachix/install-nix-action/commit/a7bc07bff241dda491476cd64104318d61552869> ci: test that a SHA-256 mismatch aborts the install
- `788d88a` <https://github.com/cachix/install-nix-action/commit/788d88a082f294f8a32334ef386308cd4458c784> install-nix: rename install_hash to install_sha256
- `1616c9a` <https://github.com/cachix/install-nix-action/commit/1616c9a22c95a0a54ff91c98d2642eb8c13df1f5> install-nix: make install_hash optional
- `f4c8156` <https://github.com/cachix/install-nix-action/commit/f4c81564be6a9591afc5e4de78481282819419b2> install-nix: validate installer's hash
- `bb0495a` <https://github.com/cachix/install-nix-action/commit/bb0495a1086c46893eee56f32fd192dfe4a15bb9> docs: bump v31 -&gt; v32
- `48ee3e5` <https://github.com/cachix/install-nix-action/commit/48ee3e5ae067ae2bb929cce004084bc74e1edfc7> ci: bump pinned actions
- Additional commits viewable in compare view <https://github.com/cachix/install-nix-action/compare/3dc140bfc76c49fbd4dd958429132e3746bcb086...382a9ed9481c7c1f94f68b72ef105b3417c73877>

> **Note**
> Automatic rebases have been disabled on this pull request as it has been open for over 30 days.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594065
base-commit: 6285f4c69c03207cf01a2e02918714c5caf4aefb
