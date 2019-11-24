From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenpower: init at 0.1.5
Date: Sun, 24 Nov 2019 19:23:57 +0000
Message-ID: <73814.r321980014@nixpkgs.nixlore.dev>
In-Reply-To: <73814@nixpkgs.nixlore.dev>
References: <73814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73814#pullrequestreview-321980014
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a few failures, not sure if you want to mark it broken for the incompatible kernel+hardening combinations:

```
[12 built (2 failed), 26 copied (2111.5 MiB), 956.3 MiB DL]
error: build of '/nix/store/zldz13zp5pwjdz00a17a7bnj5c3ihfra-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73814
2 package are marked as broken and were skipped:
linuxPackages_hardkernel_4_14.zenpower linuxPackages_hardkernel_latest.zenpower

2 package failed to build:
linuxPackages_4_4.zenpower linuxPackages_4_9.zenpower

11 package were built:
linuxPackages-libre.zenpower linuxPackages.zenpower linuxPackages_4_14.zenpower linuxPackages_5_3.zenpower linuxPackages_hardened.zenpower linuxPackages_latest-libre.zenpower linuxPackages_latest_hardened.zenpower linuxPackages_latest_xen_dom0.zenpower linuxPackages_testing_bcachefs.zenpower linuxPackages_testing_hardened.zenpower linuxPackages_xen_dom0.zenpower
```
