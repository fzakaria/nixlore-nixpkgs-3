From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] neovim: 0.1.4 -> 0.1.5 (and related dependencies)
Date: Mon, 22 Aug 2016 10:18:48 +0000
Message-ID: <17906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17906
X-GitHub-Login: garbas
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
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- neovimLibvterm: a9c7c6f -> 487f21db
- libmpack: 071d944c -> 80bd55e

---

This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/17906)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17906
base-commit: b8b668fc031a855518d141b4f528e2d7836dc577
