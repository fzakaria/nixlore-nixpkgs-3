From: "mdsib" <mdsib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] znc: 1.6.5 -> 1.6.6
Date: Fri, 09 Mar 2018 02:56:41 +0000
Message-ID: <36596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36596
X-GitHub-Login: mdsib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This version of znc fixes `--makepem` segfault. See the changelog here: [znc 1.6.6 changelog](https://github.com/znc/znc/releases/tag/znc-1.6.6)

Additionally, this change keeps service's file configuration's `Version` up to date with znc's version.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36596
base-commit: 8b097fc7f66a657467e566ea1c1ff94f66c5b03a
