From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chessx: install chessx.desktop file
Date: Wed, 23 Mar 2016 22:30:29 +0000
Message-ID: <14169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14169
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x ] NixOS
  - [x ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` : none do
- [x ] Tested execution of all binary files (usually in `./result/bin/`): yes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

_Please note, that points are not mandatory, but rather desired._

This installs the chessx.desktop file associating `chessx` with .pgn files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14169
base-commit: c18106a223fe73dcb95b3d66b5a435a85126293e
