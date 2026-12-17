From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stalwart_1: 1.2.4 -> 1.3.1; stalwart_1.spam-filter: 3.0.5 -> 3.0.6; stalwart_1.webui: 2.2.0 -> 2.3.1
Date: Thu, 17 Dec 2026 07:58:41 +0000
Message-ID: <603561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603561
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217075841.h9Uq1qCTE0-wPV2F7tknkb4gmoA6lA7CKz2jA3IBilY@z>

stalwart_1: 1.2.4 -> 1.3.1

* diff: https://github.com/stalwartlabs/stalwart/compare/v1.2.4...v1.3.1
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v1.3.1

---

stalwart_1.spam-filter: 3.0.5 -> 3.0.6

* diff: https://github.com/stalwartlabs/spam-filter/compare/v3.0.5...v3.0.6
* changelog: https://github.com/stalwartlabs/spam-filter/releases/tag/v3.0.6

---

stalwart_1.webui: 2.2.0 -> 2.3.1

* diff: https://github.com/stalwartlabs/webui/compare/v2.2.0...v2.3.1
* changelog: https://github.com/stalwartlabs/webui/releases/tag/v2.3.1

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603561
base-commit: 086bdaf7401885c52ed218034ddbbc7621121a27
