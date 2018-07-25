From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: detect extlinux bootloader
Date: Wed, 25 Jul 2018 20:55:39 +0000
Message-ID: <44108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44108
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sd-images use extlinux. With this change, nixos-generate-config can also be used on the Raspberry Pi 3 and it generates a bootable config.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44108
base-commit: 8d630b308752dbdb8b746d2ae986b7c388dd8ac3
