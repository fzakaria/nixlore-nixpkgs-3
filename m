From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: init at 9.003.02
Date: Tue, 10 Mar 2020 17:35:29 +0000
Message-ID: <81835.r372175414@nixpkgs.nixlore.dev>
In-Reply-To: <81835@nixpkgs.nixlore.dev>
References: <81835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81835#pullrequestreview-372175414
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commit LGTM

```
[14 built (1 failed), 30 copied (2381.9 MiB), 1097.5 MiB DL]
error: build of '/nix/store/9kaiqm1p6s3ciw7ahbvak8wbaqyn4841-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81835
2 package marked as broken and skipped:
linuxPackages_hardkernel_4_14.r8125 linuxPackages_hardkernel_latest.r8125

1 package failed to build:
linuxPackages_testing_hardened.r8125

13 package built:
linuxPackages-libre.r8125 linuxPackages.r8125 linuxPackages_4_14.r8125 linuxPackages_4_19.r8125 linuxPackages_4_4.r8125 linuxPackages_4_9.r8125 linuxPackages_5_5.r8125 linuxPackages_hardened.r8125 linuxPackages_latest-libre.r8125 linuxPackages_latest_hardened.r8125 linuxPackages_latest_xen_dom0.r8125 linuxPackages_testing_bcachefs.r8125 linuxPackages_xen_dom0.r8125
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
