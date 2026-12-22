From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-26.05] element-call: 0.29.0 -> 0.30.2
Date: Tue, 22 Dec 2026 20:49:47 +0000
Message-ID: <606133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606133
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222204947.H2gvcG0NB4ATS__bkyAuFtLPKG_1LIKvL8MW9QqbY8Q@z>

- **element-call: 0.28.0 -> 0.28.2**
- **element-call: 0.28.2 -> 0.29.0**
- **element-call: 0.29.0 -> 0.30.2**

Changelog: https://github.com/element-hq/element-call/releases/tag/v0.28.1
Changelog: https://github.com/element-hq/element-call/releases/tag/v0.28.2
Changelog: https://github.com/element-hq/element-call/releases/tag/v0.29.0
Changelog: https://github.com/element-hq/element-call/releases/tag/v0.30.0
Changelog: https://github.com/element-hq/element-call/releases/tag/v0.30.1
Changelog: https://github.com/element-hq/element-call/releases/tag/v0.30.2
Diff: element-hq/element-call@v0.28.0...v0.30.2

Includes fixes for the following security advisories:

- MATRIXSEC-2026-1882 (Critical, GHSA-f7mj-mq4w-h54w)
- MATRIXSEC-2026-1897 (Critical, GHSA-45gv-27rj-p9hg)
- MATRIXSEC-2026-1903 (Critical, GHSA-847h-2gmw-xp5h)
- MATRIXSEC-2026-1894 (Critical, GHSA-88h7-52fr-r3r8)
- RUSTSEC-2026-0650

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
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606133
base-commit: 259ae4a2cbbd8d2a49f6111f56912a95e7159438
