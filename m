From: "myguidingstar-zz" <myguidingstar-zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] fcitx-unikey: init at 0.2.5
Date: Thu, 11 Aug 2016 09:09:42 +0000
Message-ID: <17660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17660
X-GitHub-Login: myguidingstar-zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fcitx Input method Engine for Vietnamese language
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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

For code review: This new package is mostly identical to an existing one:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/inputmethods/fcitx-engines/fcitx-hangul/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17660
base-commit: 40f6d7ea5d20c35a949c74f02af2b8be4057227f
