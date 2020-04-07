From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Tue, 07 Apr 2020 03:04:22 +0000
Message-ID: <84542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Todo list:

- [x] port patches / fix broken behaviour in these packages
  - [x] plasma-workspace
    - [x] 0001-startkde.patch
    - [x] 0002-absolute-wallpaper-install-dir.patch
  - [x] kde-gtk-config
    - [ ] follow-symlinks.patch
    - [x] gsettings.patch
  - [x] sddm plasma theme
    - [x] fix background image

- [x] fix broken packages:
  - [x] deepin.dde-kwin
  - [x] deepin.startdde
  - [x] kdecoration-viewer

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84542
base-commit: f12217c366cedaf69ec7b1cb51c0be10c16f4dcd
