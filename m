From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_5_3.openafs_1_8: fix build
Date: Fri, 20 Sep 2019 18:51:57 +0000
Message-ID: <69161.r291339372@nixpkgs.nixlore.dev>
In-Reply-To: <69161@nixpkgs.nixlore.dev>
References: <69161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69161#pullrequestreview-291339372
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Passes nix-review on x86_64-linux (non-NixOS without sandboxing)
```
3 package failed to build:
linuxPackages_hardened.openafs_1_8 linuxPackages_latest_hardened.openafs_1_8 linuxPackages_testing_hardened.openafs_1_8

11 package were build:
linuxPackages-libre.openafs_1_8 linuxPackages.openafs_1_8 linuxPackages_4_14.openafs_1_8 linuxPackages_4_4.openafs_1_8 linuxPackages_4_9.openafs_1_8 linuxPackages_5_2.openafs_1_8 linuxPackages_5_3.openafs_1_8 linuxPackages_latest-libre.openafs_1_8 linuxPackages_latest_xen_dom0.openafs_1_8 linuxPackages_testing_bcachefs.openafs_1_8 linuxPackages_xen_dom0.openafs_1_8
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
