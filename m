From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add a module for Emacs daemon
Date: Mon, 20 Jun 2016 04:49:12 +0000
Message-ID: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- fix #15807 
- Several users are manually adding a systemd user service to their configuration.nix. A NixOS module avoid copy/pasting half-baked definitions.
###### Things done
- [x] Tested using sandboxing
- Built on platform(s)
  - [x] NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @TikhonJelvis @anderspapitto @PierreR @ttuegel @rvl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16356
base-commit: 14a42dba66bb6258e13724b8b3ebddffff2a4a2f
