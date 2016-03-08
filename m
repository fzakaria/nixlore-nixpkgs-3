From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] transmission: 2.90 -> 2.92
Date: Tue, 08 Mar 2016 14:55:09 +0000
Message-ID: <13762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13762
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS (x
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review transmission"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This update is mandatory because the old version has been removed from the download servers.

Old link: https://transmission.cachefly.net/transmission-2.90.tar.xz

cc @astsmtl @vcunat @wizeman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13762
base-commit: 39305795a775d96377358f263d56fd2d990b13e4
