From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/rayfish: init
Date: Sun, 13 Dec 2026 11:38:14 +0000
Message-ID: <601808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113814.np3_hYU1s4qWaCCLINBg05DD8eJ9ufKRHCCSAotFR_U@z>

Adds the `services.rayfish` NixOS module for [Rayfish](https://rayfish.xyz) (`pkgs.rayfish`), along with a NixOS VM test and 27.05 release note entry.

Related: nix-darwin/nix-darwin#1953

cc @debtquity @Br1ght0ne

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] (`nixosTests.rayfish`).
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601808
base-commit: 22e3ae0df8a2bac2ba6dee537656c7266b4b08cd
