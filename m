From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: use wrapQtAppsHook
Date: Tue, 06 Aug 2019 20:39:35 +0000
Message-ID: <66222.r271601279@nixpkgs.nixlore.dev>
In-Reply-To: <66222@nixpkgs.nixlore.dev>
References: <66222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66222#pullrequestreview-271601279
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` mostly passes on NixOS (I believe the packages are broken on master)
diff LGTM

```
[18 built (2 failed), 72 copied (2812.6 MiB), 1333.0 MiB DL]
error: build of '/nix/store/430zfb4rdb9qhlbhgbbhgsj4f5rcisk5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/66222
2 package are marked as broken and were skipped:
linuxPackages_hardkernel_4_14.virtualbox linuxPackages_hardkernel_latest.virtualbox

2 package failed to build:
linuxPackages-libre.virtualbox linuxPackages_latest-libre.virtualbox

16 package were build:
linuxPackages.virtualbox linuxPackages_4_14.virtualbox linuxPackages_4_4.virtualbox linuxPackages_4_9.virtualbox linuxPackages_5_1.virtualbox linuxPackages_5_2.virtualbox linuxPackages_hardened.virtualbox linuxPackages_latest_hardened.virtualbox linuxPackages_latest_xen_dom0.virtualbox linuxPackages_testing_bcachefs.virtualbox linuxPackages_testing_hardened.virtualbox linuxPackages_xen_dom0.virtualbox virtualbox virtualboxHardened virtualboxHeadless virtualboxWithExtpack
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
