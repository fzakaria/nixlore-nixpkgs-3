From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libagar: init at 1.5
Date: Sun, 28 Aug 2016 22:12:48 +0000
Message-ID: <18070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18070
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A C GUI toolkit. Not used by anything in the repositories so set to lowPrio to not burden hydra needlessly.

Note: Depended on the now merged bsdbuild (https://github.com/NixOS/nixpkgs/pull/18069).
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note: Seems there's a bug in i3wm with bad widget positioning. xfce shows agartest works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18070
base-commit: 4677ad04c95c7ce510401a84ab2c9ed69c097298
