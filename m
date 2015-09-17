From: "LiliDeng" <LiliDeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOS on Hyper-v
Date: Thu, 17 Sep 2015 08:09:00 +0000
Message-ID: <9899.c140998946@nixpkgs.nixlore.dev>
In-Reply-To: <9899@nixpkgs.nixlore.dev>
References: <9899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9899#issuecomment-140998946
X-GitHub-Login: LiliDeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks William for your quick response so much.
Does it mean NixOS can't install on hyper-v currently? Any plan for this? Also Microsoft has developed the hyper-v kernel modules, can it apply into NixOS?
We are trying this to see if we can run NixOS on Microsoft Azure.

Thanks,
Lili
From: William A. Kennington III [mailto:notifications@github.com]
Sent: Thursday, September 17, 2015 3:51 PM
To: NixOS/nixpkgs nixpkgs@noreply.github.com
Cc: Lili Deng (Wicresoft) v-lide@microsoft.com
Subject: Re: [nixpkgs] Install NixOS on Hyper-v (#9899)

We are missing the hyperv kernel modules from the initrd part of the ISO
and I believe we are lacking detection in hardware configuration.

On Thu, Sep 17, 2015, 00:41 LiliDeng <notifications@github.com<mailto:notifications@github.com>> wrote:

> We installed it by following steps here
> http://nixos.org/nixos/manual/sec-installation.html against hyper-v
>
> After reboot hit below issues, do you know if the NixOS can run against
> hyper-v? Is it the issue related with our configuration?
>
> Issue -
> waiting for device /dev/disk/by-uuid/... to appear...
> Time out waiting for device /dev/disk/by-uuid/..., trying to mount anyway.
> mounting /dev/disk/by-uuid/... on /...
> mount: mounting /dev/disk/by-uuid... on /mnt/root/ failed: No such file or
> directory
>
> An error occurred in stage 1 of the boot process, which must mount the
> root filesystem on /mnt-root and then start stage 2. Press one of the
> following keys:
>
> r) to reboot immediately
> *) to ignore the error and continue
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9899.

—
Reply to this email directly or view it on GitHubhttps://na01.safelinks.protection.outlook.com/?url=https%3a%2f%2fgithub.com%2fNixOS%2fnixpkgs%2fissues%2f9899%23issuecomment-140995118&data=01%7c01%7cv-lide%40064d.mgd.microsoft.com%7cb9b1c8f8e75048b31f4208d2bf34c800%7c72f988bf86f141af91ab2d7cd011db47%7c1&sdata=DRtL%2boohIJdX3oTCxEKLe2N1MQ2PHDzChLREMZJTaag%3d.
