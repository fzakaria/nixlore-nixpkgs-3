From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Use Git Version of Grub
Date: Wed, 13 Nov 2013 22:49:47 +0000
Message-ID: <1213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1213
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of grub2 doesn't have the same level of boot support for btrfs / zfs that the git version does. This patch adds the option to use a development version of grub which tracks a similar version to that of archlinux / gentoo.
Additionally, update the grub configuration scripts to handle more complex setups such as full zfs on root.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1213
base-commit: c0e93ca39d30fc5ace819040e2a25ef323e8bb36
