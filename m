From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 20.02.00 -> 20.03.00
Date: Wed, 08 Apr 2020 02:35:15 +0000
Message-ID: <84366.r389615266@nixpkgs.nixlore.dev>
In-Reply-To: <84366@nixpkgs.nixlore.dev>
References: <84366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84366#pullrequestreview-389615266
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/84366
2 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.fwts-efi-runtime linuxPackages_hardkernel_latest.fwts-efi-runtime

1 package failed to build:
linuxPackages_testing_bcachefs.fwts-efi-runtime

17 packages built:
fwts linuxPackages-libre.fwts-efi-runtime linuxPackages.fwts-efi-runtime linuxPackages_4_14.fwts-efi-runtime linuxPackages_4_19.fwts-efi-runtime linuxPackages_4_4.fwts-efi-runtime linuxPackages_4_9.fwts-efi-runtime linuxPackages_5_5.fwts-efi-runtime linuxPackages_5_6.fwts-efi-runtime linuxPackages_hardened.fwts-efi-runtime linuxPackages_latest-libre.fwts-efi-runtime linuxPackages_latest_hardened.fwts-efi-runtime linuxPackages_latest_xen_dom0.fwts-efi-runtime linuxPackages_latest_xen_dom0_hardened.fwts-efi-runtime linuxPackages_testing_hardened.fwts-efi-runtime linuxPackages_xen_dom0.fwts-efi-runtime linuxPackages_xen_dom0_hardened.fwts-efi-runtime
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
