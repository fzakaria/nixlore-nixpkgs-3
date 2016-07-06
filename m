From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Move some fixes from Gnome 3.18 to 3.20
Date: Wed, 06 Jul 2016 08:11:57 +0000
Message-ID: <16747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16747
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
- Built on platform(s)
  - [x] NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- [x] can't build totem anymore (issue #16757)
- [x] Nautilus extensions do not appear
- [ ] I can't get any music displayed in gnome-music

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16747
base-commit: 5f3c4bd11ebdd88d56dbf81ebb997832c7b82f3b
