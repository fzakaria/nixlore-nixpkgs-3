From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel build is not sandboxed
Date: Tue, 08 Dec 2020 10:30:09 +0000
Message-ID: <60416.c740534095@nixpkgs.nixlore.dev>
In-Reply-To: <60416@nixpkgs.nixlore.dev>
References: <60416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60416#issuecomment-740534095
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh : the server that has the terms in /proc/cmdline is now gone (but I can confirm that it had `ahci.mobile_lpm_policy=0 dm_mod.use_blk_mq=0 scsi_mod.use_blk_mq=0` in it). All my remaining machines now have a "standard" content there so I’m now unable to reproduce this...

If you believe that the recent change fixed that feel free to close the issue!
