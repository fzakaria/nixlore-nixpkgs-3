From: "benknight135" <benknight135@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] playwright: 1.64.1 -> 1.65.2, python3Packages.playwright: 1.64.0 -> 1.65.3, playwright-mcp: 0.0.83 -> 0.0.84
Date: Sat, 28 Nov 2026 12:04:17 +0000
Message-ID: <594554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594554
X-GitHub-Login: benknight135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128120417.qse-VGx131M_OC-2XsXNL4A53qVnBUutY3-SlZi0huo@z>

Bumps playwright via `pkgs/development/web/playwright/update.sh`
 - Bumps playwright to 1.65.2 (https://github.com/microsoft/playwright/releases/tag/v1.65.2)
 - Bumps playwright-python to 1.65.3 (https://github.com/microsoft/playwright-python/releases/tag/v1.65.3)
 - Bumps playwright-mcp to 0.0.84 (https://github.com/microsoft/playwright-mcp/releases/tag/v0.0.84)

Updates playwright update script (update.sh) to playwright-python new commit pinned driver version.

Changes for the updated playwright-python packages:
 - Rebased driver-location.patch: upstream rewrote compute_driver_executable to raise when no bundled Node.js is present.
 - Removed obsolete pyee dependency.

There is an existing PR that updates to 1.65.0 but submitter has abandoned it: https://github.com/NixOS/nixpkgs/pull/585789

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594554
base-commit: b492917abd8f07e5766e242749aa8118bf6a9f0f
