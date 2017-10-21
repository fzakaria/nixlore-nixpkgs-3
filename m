From: "SeanZicari" <SeanZicari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xosview2: init at 2.2.2
Date: Sat, 21 Oct 2017 03:28:26 +0000
Message-ID: <30629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30629
X-GitHub-Login: SeanZicari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change


xosview is a handy utility that I wanted to have a nix package for.

http://xosview.sourceforge.net/

This program does not yet support all of the possible libraries it can be compiled to use. From the README:

> The configure script will attempt to look for the xpm library to load
    background images with.  It will also look for the Xft library for freetype2
    font support.  If it finds the SM/ICE libraries it will configure support
    for working as a session client.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30629
base-commit: 6475fa9b2584aa990c6e7e8444a4af73d6f2e74c
