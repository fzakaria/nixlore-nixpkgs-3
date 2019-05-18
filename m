From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] u-boot: 2018.09 -> 2019.04 (+ ATF update and boards)
Date: Sat, 18 May 2019 02:22:40 +0000
Message-ID: <61652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61652
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

 * Updates u-boot
 * Adds new boards derivatives of Sopine (Pine64LTS, Pinebook)
 * Updates ATF from 2.0 to 2.1
 * Updates Allwinner ATF to upstream, otherwise Pinebook GFX init won't work in u-boot

* * *

For the changelog:

 * [2019.04 Announcement](https://lists.denx.de/pipermail/u-boot/2019-April/364431.html)
 * [rc4](https://lists.denx.de/pipermail/u-boot/2019-March/362174.html)
 * [rc3](https://lists.denx.de/pipermail/u-boot/2019-March/360728.html)
 * [rc2](https://lists.denx.de/pipermail/u-boot/2019-February/359463.html)
 * [rc1](https://lists.denx.de/pipermail/u-boot/2019-February/357902.html)
 * [2019.01 Announcement](https://lists.denx.de/pipermail/u-boot/2019-January/354598.html)
 * [rc3](https://lists.denx.de/pipermail/u-boot/2019-January/353882.html)
 * [rc2](https://lists.denx.de/pipermail/u-boot/2018-December/352385.html)
 * [rc1](https://lists.denx.de/pipermail/u-boot/2018-December/350498.html)
 * [2018.11 Announcement](https://lists.denx.de/pipermail/u-boot/2018-November/347424.html)
 * [rc2](https://lists.denx.de/pipermail/u-boot/2018-October/344567.html)
 * [rc1](https://lists.denx.de/pipermail/u-boot/2018-October/342659.html)

(Looks like we're not having real changelogs anymore with version updates :/)

###### Things done

- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Also, boot fine on my Pinebook (new 11" 1080p).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61652
base-commit: 96e513df82579114bb95f899d7dae7b8eefb9219
