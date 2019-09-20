From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] broadcom_sta: fix build on linux-5.1
Date: Fri, 20 Sep 2019 22:39:12 +0000
Message-ID: <69167.r291423707@nixpkgs.nixlore.dev>
In-Reply-To: <69167@nixpkgs.nixlore.dev>
References: <69167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69167#pullrequestreview-291423707
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Passes nix-review on x86_64-linux:
```
2 package are marked as broken and were skipped:
linuxPackages_hardkernel_4_14.broadcom_sta linuxPackages_hardkernel_latest.broadcom_sta

1 package failed to build:
linuxPackages-libre.broadcom_sta

13 package were build:
linuxPackages.broadcom_sta linuxPackages_4_14.broadcom_sta linuxPackages_4_4.broadcom_sta linuxPackages_4_9.broadcom_sta linuxPackages_5_1.broadcom_sta linuxPackages_5_2.broadcom_sta linuxPackages_hardened.broadcom_sta linuxPackages_latest-libre.broadcom_sta linuxPackages_latest_hardened.broadcom_sta linuxPackages_latest_xen_dom0.broadcom_sta linuxPackages_testing_bcachefs.broadcom_sta linuxPackages_testing_hardened.broadcom_sta linuxPackages_xen_dom0.broadcom_sta
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
