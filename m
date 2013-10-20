From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add Grub Development Version / Update Grub Configuration Module
Date: Sun, 20 Oct 2013 23:04:53 +0000
Message-ID: <1101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1101
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of grub2 doesn't have the same level of boot support for btrfs / zfs that the bazaar version does. This patch adds the option to use a development version of grub which tracks a similar version to that of archlinux / gentoo.
Additionally, update the grub configuration scripts to handle more complex setups such as full zfs on root.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1101
base-commit: 9726dded2745e98387b5472119fd67202bf4c8c6
