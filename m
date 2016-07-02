From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] flashtool: 0.9.14.0 -> 0.9.22.3
Date: Sat, 02 Jul 2016 10:43:50 +0000
Message-ID: <16662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16662
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- update to support newer phones
- make the package more NixOS-like:
  - [ ] replace the original FlashTool shellscript and use makeWrapper to recreate its functionality
  - [ ] replace the bundled utilities by ones provided by NixOS, where applicable
  - [ ] add new packages to NixOS (eg. unyaffs, XperiFirm,...) and use those, whenever possible
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16662
base-commit: 3c87ec15c6adc55cc33b654cb3ce6491959caa02
