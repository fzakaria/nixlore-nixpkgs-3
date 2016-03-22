From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] utox: 0.5.0 -> 0.7.0, libtoxcore: 20160131 -> 20160319
Date: Tue, 22 Mar 2016 07:43:03 +0000
Message-ID: <14116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14116
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14116
base-commit: 4aca172b19a4f5958a1b60aeb51816ae341a2c71
