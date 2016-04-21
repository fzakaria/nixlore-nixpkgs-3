From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tinc-haskell: init at 20160419
Date: Thu, 21 Apr 2016 15:18:39 +0000
Message-ID: <14873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14873
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds package tinc-haskell, a dependency manager for Haskell.
###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nixx.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14873
base-commit: 11e252e5a08e27d189f4688b99b88a4e4859bcee
