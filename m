From: "otakutyrant" <otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libass: enable libunibreak
Date: Fri, 11 Dec 2026 14:38:18 +0000
Message-ID: <600841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600841
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211143818.TRX_t30f-ZaOOFhzqXvfTLtvjVbV6LonYWizmZHnn7M@z>

Make libass support unibreak for CJK users. [The support is also enabled on Arch Linux.](https://gitlab.archlinux.org/archlinux/packaging/packages/libass/-/blob/main/PKGBUILD?ref_type=heads#L42)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600841
base-commit: bb421d20ff62df8749276d2d5926a79e469a8fb8
