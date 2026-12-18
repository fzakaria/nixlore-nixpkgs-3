From: "DarkGuibrine" <DarkGuibrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] keyguard: 3.11.0 -> 3.15.0
Date: Fri, 18 Dec 2026 01:56:20 +0000
Message-ID: <604029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604029
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218015620.8V-L_lmTkk4oidcDzxOmx_X0mBILwyWOypSEAp20jAg@z>

Updates keyguard from 3.11.0 to 3.15.0.

Also tries to fix 2 problems I found: the update.sh could not read the hash that Nix printed, and the Gradle heap was too low for compilation, so I raised it from 4 to 6 GiB.

Built on my machine x86_64-linux and also in the review-gha Actions.

Original wording (Portuguese)
Atualiza o keyguard da versao 3.11.0 pra versao 3.15.0.

E tambem tenta corrigir 2 problemas que encontrei. o update.sh nao conseguia ler o hash que o nix imprimia e o Heap do Gradle estava baixo de mais pra compilaçao aumentei de 4 pra 6 gigas.

Buildado na minha maquina x86_64-linux e tambem no actions do review-gha.

Fecha #603506.

Closes #603506

Changelog: https://github.com/AChep/keyguard-app/releases/tag/r20261217

I used OpenCode with DeepSeek V4.1 Flash 1214 to assist me. I reviewed and tested the result.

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
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604029
base-commit: 34fa3d5f9f53a4d2293b8ab756dfb4800c3ddccb
