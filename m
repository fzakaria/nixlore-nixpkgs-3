From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Sat, 04 Apr 2020 03:02:29 +0000
Message-ID: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #74355
Fixes #81894

###### To-Do list:

- [x] Fix loading of shared libraries as observed in Plasma and Quassel Core (fixed by @DizFer, thanks!)
- [ ] Update the following broken packages or move them back to Qt 5.12 if no fix is available
  - [x] boomerang
  - [x] chatterino2
  - [ ] deepin.* (does not build on master)
  - [x] diffpdf
  - [x] digikam
  - [x] falkon
  - [x] golden-cheetah
  - [x] ibus-engines.mozc
  - [x] lumina.lumina-pdf
  - [x] megasync
  - [x] lxqt.*
  - [x] mpc-qt
  - [ ] netease-cloud-music (does not start on master)
  - [x] nheko
  - [x] notepadqq
  - [x] qgroundcontrol
  - [x] qlcplus
  - [x] qtox
  - [x] quassel
  - [x] quaternion
  - [x] rockbox_utility
  - [x] rssguard
  - [x] sdrangel
  - [x] smplayer
  - [x] smtube

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84232
base-commit: c981eb7eb8efc40dce1653053ea1ab530712e2ee
