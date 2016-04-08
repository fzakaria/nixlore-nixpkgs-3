From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lxmenu-data: init at 0.1.5
Date: Fri, 08 Apr 2016 13:47:27 +0000
Message-ID: <14537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14537
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides menus for LXDE, or for e.g. PCManFM if no desktop environment is installed. On Arch, PCManFM depends on this package, so we can consider doing the same here. I did not yet do this, however. CC @ttuegel, maintainer of PCManFM

I put it in pkgs/desktops/lxde/core, because I did not know where else to put it. This directory did not exists before this PR, so please tell me if it's not right. At the moment LXDE is not yet packaged in nixpkgs, so maybe this can be misleading.

**Edit:** Maybe pkgs/data/misc?
###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14537
base-commit: ab9b693321f5d8825448d352d4852a2ec3804bf0
