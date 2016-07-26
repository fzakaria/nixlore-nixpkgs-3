From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neomutt: 20160611 -> 20160723
Date: Tue, 26 Jul 2016 08:12:07 +0000
Message-ID: <17268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17268
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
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

For information about what has changes, please refer to
http://www.neomutt.org/2016/07/23/release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17268
base-commit: 375ae11a344b05f9c1cbc226db4d6c3cddd30623
