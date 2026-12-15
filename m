From: "dfjay" <dfjay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker-compose-language-service: 0.2.0 -> 1.0.0
Date: Tue, 15 Dec 2026 21:56:12 +0000
Message-ID: <602971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602971
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215215612.IDe1C73Qb63K_cw3r-D-ZEJ5Bett2JqtHEjzRWaEwTE@z>

Upstream has archived [microsoft/compose-language-service](https://github.com/microsoft/compose-language-service) and moved development to the [microsoft/vscode-containers](https://github.com/microsoft/vscode-containers/tree/main/packages/compose-language-service) monorepo

[Changelog](https://github.com/microsoft/vscode-containers/blob/microsoft-compose-language-service-v1.0.0/packages/compose-language-service/CHANGELOG.md)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602971
base-commit: 180f566fb9c0e90614ab5d85fb0b1270267b9dfa
