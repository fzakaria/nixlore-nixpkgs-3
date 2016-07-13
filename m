From: "wscott" <wscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add package for BitKeeper-7.3
Date: Wed, 13 Jul 2016 16:12:59 +0000
Message-ID: <16928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16928
X-GitHub-Login: wscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Easier access to BitKeeper for nixpkg users.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Needed to update URLs for tomcrypt and tommath libraries.
Updated tommath to a more recent version, but the one other
package in nixpkgs that uses it still works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16928
base-commit: 5d0014801ecfad8f977b2b69b284b7043c564141
