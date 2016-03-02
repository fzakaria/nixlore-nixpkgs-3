From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sweethome3d: 4.6.2 -> 5.2
Date: Wed, 02 Mar 2016 20:34:35 +0000
Message-ID: <13627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13627
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Also updated editors to latest version.

Tested the applications and everything seem to
work at least as well as previous version.

cc @edwtjo

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13627
base-commit: 17d1cd2efa43258b331868708b56c71f162c8c15
