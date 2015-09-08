From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stage-1-init: add support for the ability of specify a name of squashfs image
Date: Tue, 08 Sep 2015 11:09:59 +0000
Message-ID: <9722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9722
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very useful to have such ability, since sometimes exists a need to create bootable USB flash drive with multiple distributives and their versions. Currently with NixOS it's only possible to create one more partition with squashfs image. After that change you can specify the name of squashfs image (like `boot.iso=nixos32/rootfs.squashfs` in the boot kernel options of bootloader config), and the need in creation additional partition will dissapear.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9722
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
