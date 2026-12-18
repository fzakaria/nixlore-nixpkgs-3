From: "0x7A6B2E63" <0x7A6B2E63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zxc: init at v1.1.0
Date: Fri, 18 Dec 2026 23:35:48 +0000
Message-ID: <604449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604449
X-GitHub-Login: 0x7A6B2E63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218233548.GE55SspUNusgOsLcE2zMeSYb1v5HLZsEophJy18beNs@z>

zxc v1.1.0 - Lossless compression C library built for ultra-fast decode. Developed by [@hellobertrand](https://github.com/hellobertrand).

I propose myself as a maintainer.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604449
base-commit: 345241aec3002d0353bec1f0ab1efd6630c30c35
