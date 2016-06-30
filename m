From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] drumstick: init at 1.0.2
Date: Thu, 30 Jun 2016 12:12:40 +0000
Message-ID: <16621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16621
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I started trying to package the new KDE [Minuet](https://minuet.kde.org/) program and I ran into this as a missing dependency. [Drumstick's website](http://drumstick.sourceforge.net/) points out that it has official packages in some popular distros, so it seems fine to include this in Nixpkgs.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is my first Nix package, so please do not refrain from nitpicking - I need to learn! 😃

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16621
base-commit: 29bf0796a70d41efc6915057f08ae241a5c6a520
