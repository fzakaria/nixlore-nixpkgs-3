From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] xorg-server-1.18 and fglrx compat
Date: Mon, 23 May 2016 11:13:12 +0000
Message-ID: <15639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15639
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #15583 and  #12420. I'm running fine on it now, after solving the evdev problem. I'll wait a few days before merging to master; you can pre-test earlier if you like as rebuild impact is minimal.

---
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of **some** pkgs that depend on this change
- [X] Tested execution of **some** binary files (usually in `./result/bin/`)
- [X] _probably_ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15639
base-commit: 24b715d16d7dfe8cc89f6bbe2017bff4a0358feb
