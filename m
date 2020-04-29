From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r8125: 9.003.02 -> 9.003.05
Date: Wed, 29 Apr 2020 14:10:30 +0000
Message-ID: <85669.c621236026@nixpkgs.nixlore.dev>
In-Reply-To: <85669@nixpkgs.nixlore.dev>
References: <85669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85669#issuecomment-621236026
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the result of my ``nixpkgs-review pr 85669``. Take some of this with a grain of salt b/c of the "out of space" issue mentioned above.

```
https://github.com/NixOS/nixpkgs/pull/85669
2 package marked as broken and skipped:
linuxPackages_hardkernel_4_14.r8125 linuxPackages_hardkernel_latest.r8125

6 package failed to build:
linuxPackages_5_6.r8125 linuxPackages_latest-libre.r8125 linuxPackages_latest_hardened.r8125 linuxPackages_latest_xen_dom0.r8125 linuxPackages_latest_xen_dom0_hardened.r8125 linuxPackages_xen_dom0_hardened.r8125

10 package built:
linuxPackages-libre.r8125 linuxPackages.r8125 linuxPackages_4_14.r8125 linuxPackages_4_19.r8125 linuxPackages_4_4.r8125 linuxPackages_4_9.r8125 linuxPackages_5_5.r8125 linuxPackages_hardened.r8125 linuxPackages_testing_bcachefs.r8125 linuxPackages_xen_dom0.r8125
```
