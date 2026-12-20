From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sillytavern: 1.19.1 -> 1.20.1
Date: Sun, 20 Dec 2026 21:16:23 +0000
Message-ID: <605219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605219
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220211623.xbs_h9RitUdN1dC0GfXmtrFOYkrGfDwcx_SIZ072-bI@z>

Zero complications in build.
Process starts fine.
e2e testing goes as far as running the binary and observing it does not crash or log issues.

I am requesting guidance on how to have the major breaking change from `1.19.1` to `1.20.0`.
The update translates state format, migrating it irreversibly to `1.20.0`s format.
Is there a process I must perform to secure this theoretical inconvenience that may occur?

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605219
base-commit: 9257755b4916549498d8f2ee4f9e9e19249d0b79
