From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mixxx: 2.5.6 -> 2.6.1
Date: Wed, 23 Dec 2026 19:33:10 +0000
Message-ID: <606591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606591
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump. 
Resolves #606210

## Things done

- [X ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606591
base-commit: bb2b9a9f8cc8cb017b61df875766b2366721bebf
