From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOS on Hyper-v
Date: Thu, 17 Sep 2015 07:51:17 +0000
Message-ID: <9899.c140995118@nixpkgs.nixlore.dev>
In-Reply-To: <9899@nixpkgs.nixlore.dev>
References: <9899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9899#issuecomment-140995118
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are missing the hyperv kernel modules from the initrd part of the ISO
and I believe we are lacking detection in hardware configuration.

On Thu, Sep 17, 2015, 00:41 LiliDeng notifications@github.com wrote:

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
