From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 440.59 -> 440.64
Date: Mon, 06 Apr 2020 22:24:04 +0000
Message-ID: <84163.r388660672@nixpkgs.nixlore.dev>
In-Reply-To: <84163@nixpkgs.nixlore.dev>
References: <84163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84163#pullrequestreview-388660672
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

nixpkgs-review on NixOS (x86_64-linux):
```
4 package marked as broken and skipped:
linuxPackages_hardkernel_4_14.nvidia_x11 linuxPackages_hardkernel_4_14.nvidia_x11_beta linuxPackages_hardkernel_latest.nvidia_x11 linuxPackages_hardkernel_latest.nvidia_x11_beta

7 package failed to build:
haskellPackages.cuda linuxPackages_testing_bcachefs.nvidia_x11 python27Packages.TheanoWithCuda python27Packages.cupy python37Packages.TheanoWithCuda python37Packages.tensorflowWithCuda python38Packages.TheanoWithCuda

22 package built:
bumblebee linuxPackages-libre.nvidia_x11 linuxPackages.nvidia_x11 linuxPackages_4_14.nvidia_x11 linuxPackages_4_19.nvidia_x11 linuxPackages_4_4.nvidia_x11 linuxPackages_4_9.nvidia_x11 linuxPackages_5_5.nvidia_x11 linuxPackages_5_6.nvidia_x11 linuxPackages_hardened.nvidia_x11 linuxPackages_latest-libre.nvidia_x11 linuxPackages_latest_hardened.nvidia_x11 linuxPackages_latest_xen_dom0.nvidia_x11 linuxPackages_latest_xen_dom0_hardened.nvidia_x11 linuxPackages_testing_hardened.nvidia_x11 linuxPackages_xen_dom0.nvidia_x11 linuxPackages_xen_dom0_hardened.nvidia_x11 nvtop primus psensor python37Packages.cupy python38Packages.cupy
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
