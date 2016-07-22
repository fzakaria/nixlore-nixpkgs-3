From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] evilwm: init at 1.1.1 (#17104)
Date: Fri, 22 Jul 2016 16:54:49 +0000
Message-ID: <17178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17178
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To have a nice window manager in the packages.
It has no decorations, is fully keyboard-driven, and yet doesn't pretend to be tiling.
Just a simple tool to easily move windows around, without unnecessary complications.

(This is a resubmit of an earlier pull request, #17104, which was very flawed.)
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Minimalist window manager for the X Window System

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17178
base-commit: 575e0e27b146ea20b4d5274ea496e5d838e39273
