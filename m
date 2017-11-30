From: "yellowgh0st" <yellowgh0st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] xfce.xfdesktop: appending bug fix
Date: Thu, 30 Nov 2017 13:17:42 +0000
Message-ID: <32204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32204
X-GitHub-Login: yellowgh0st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contains Bug#12832 fix which solves issue with gtk 2.24.31 regression - grayed out folders in wallpaper choose dialog

https://bugzilla.xfce.org/show_bug.cgi?id=12832

Patch source:
https://git.xfce.org/xfce/xfdesktop/commit?id=157f5b55cfc3629d595ef38984278de5915aac27

###### Motivation for this change

Unable to change wallpapers folder in wallpaper choose dialog.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32204
base-commit: 8bc0bf6785797e01b8c91d5201950b870b87c921
