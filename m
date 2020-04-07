From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support removing python from zfs/grub closure
Date: Tue, 07 Apr 2020 17:22:48 +0000
Message-ID: <84129.r389332197@nixpkgs.nixlore.dev>
In-Reply-To: <84129@nixpkgs.nixlore.dev>
References: <84129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84129#pullrequestreview-389332197
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on master
```
https://github.com/NixOS/nixpkgs/pull/84129
6 package marked as broken and skipped:
linuxPackages_hardkernel_4_14.zfs linuxPackages_hardkernel_4_14.zfsStable linuxPackages_hardkernel_4_14.zfsUnstable linuxPackages_hardkernel_latest.zfs linuxPackages_hardkernel_latest.zfsStable linuxPackages_hardkernel_latest.zfsUnstable

7 package failed to build:
linuxPackages_5_6.zfs linuxPackages_latest-libre.zfs linuxPackages_latest_hardened.zfs linuxPackages_latest_xen_dom0.zfs linuxPackages_latest_xen_dom0_hardened.zfs linuxPackages_testing_bcachefs.zfs linuxPackages_testing_hardened.zfs

10 package built:
linuxPackages-libre.zfs linuxPackages.zfs linuxPackages_4_14.zfs linuxPackages_4_19.zfs linuxPackages_4_4.zfs linuxPackages_4_9.zfs linuxPackages_5_5.zfs linuxPackages_hardened.zfs linuxPackages_xen_dom0.zfs linuxPackages_xen_dom0_hardened.zfs
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
