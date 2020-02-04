From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 440.44 -> 440.59
Date: Tue, 04 Feb 2020 04:13:23 +0000
Message-ID: <79197.r352715028@nixpkgs.nixlore.dev>
In-Reply-To: <79197@nixpkgs.nixlore.dev>
References: <79197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79197#pullrequestreview-352715028
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Passes nixpkgs-review on x86_64-linux
I terminated the build for the cuda/tensorflow because it's big
```
5 package marked as broken and skipped:
linuxPackages_hardkernel_4_14.nvidia_x11 linuxPackages_hardkernel_4_14.nvidia_x11_beta linuxPackages_hardkernel_latest.nvidia_x11 linuxPackages_hardkernel_latest.nvidia_x11_beta python27Packages.tensorflowWithCuda

5 package failed to build:
python27Packages.cupy python37Packages.cupy python37Packages.tensorflowWithCuda python38Packages.cupy python38Packages.tensorflowWithCuda

22 package built:
bumblebee haskellPackages.cuda linuxPackages-libre.nvidia_x11 linuxPackages.nvidia_x11 linuxPackages_4_14.nvidia_x11 linuxPackages_4_19.nvidia_x11 linuxPackages_4_4.nvidia_x11 linuxPackages_4_9.nvidia_x11 linuxPackages_5_5.nvidia_x11 linuxPackages_hardened.nvidia_x11 linuxPackages_latest-libre.nvidia_x11 linuxPackages_latest_hardened.nvidia_x11 linuxPackages_latest_xen_dom0.nvidia_x11 linuxPackages_testing_bcachefs.nvidia_x11 linuxPackages_testing_hardened.nvidia_x11 linuxPackages_xen_dom0.nvidia_x11 nvtop primus psensor python27Packages.TheanoWithCuda python37Packages.TheanoWithCuda python38Packages.TheanoWithCuda
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
