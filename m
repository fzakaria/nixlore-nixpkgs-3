From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: Clearify filesystem support
Date: Wed, 08 Apr 2020 14:24:03 +0000
Message-ID: <84722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84722
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The partitioning chapter only mentions ext4. Clearify that "NixOS supports all filesystems that are supported by the used linux kernel, for example xfs, btrfs, ... zfs is natively supported through ZFS on Linux. There is also experimental support for bcachefs."

That text could be put in a info box. Maybe add a link to kernel documentation about fs

https://nixos.org/nixos/manual/#sec-installation-partitioning-formatting

https://nixos.wiki/wiki/NixOS_on_ZFS

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84722
