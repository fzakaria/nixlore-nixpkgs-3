From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS image with latest kernel & ZFS Support
Date: Thu, 04 Apr 2019 11:38:36 +0000
Message-ID: <58959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58959
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The minimal image uses the `latest` kernel for maximum hardware support. Unfortunately this causes periodic problems with having ZFS enable. In general, ZFS's releases don't guarantee support for the latest kernel release.

A currently relevant issue is https://github.com/zfsonlinux/zfs/issues/8545

I propose we disable support for ZFS in the latest-kernel minimal ISO.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58959
