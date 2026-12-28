From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] zfs_2_3: 2.3.9 -> 2.3.10
Date: Mon, 28 Dec 2026 03:37:27 +0000
Message-ID: <608322.c8138096246@nixpkgs.nixlore.dev>
In-Reply-To: <608322@nixpkgs.nixlore.dev>
References: <608322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608322#issuecomment-8138096246
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608322 --additional-package zfs_2_3.tests`
Commit: `d3876f348a35965cf89ea5cdbae5fa7dc1336282`

---
### `x86_64-linux`

  ✅ 2 tests built:

- zfs_2_3.tests.series_2_3
- zfs_2_3.tests.installer

  ✅ 11 packages built:

- python313Packages.pyzfs_2_3
- python314Packages.pyzfs_2_3
- zfs_2_3
- linuxPackages_zen.zfs_2_3 (linuxKernel.packages.linux_zen.zfs_2_3)
- linuxPackages_xanmod_stable.zfs_2_3 (linuxKernel.packages.linux_xanmod_stable.zfs_2_3, linuxKernel.packages.linux_xanmod_latest.zfs_2_3, linuxPackages_xanmod_latest.zfs_2_3)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3)
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_7_3.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_18.zfs_2_3)
