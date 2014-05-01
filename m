From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Allow setting the boot root explicitly
Date: Thu, 01 May 2014 06:32:42 +0000
Message-ID: <2456.c41884482@nixpkgs.nixlore.dev>
In-Reply-To: <2456@nixpkgs.nixlore.dev>
References: <2456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2456#issuecomment-41884482
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eelco Dolstra notifications@github.com writes:

> Well, we've never claimed that 14.04 supports having /boot on ZFS, so
> I don't think we should add ad-hoc options for that...

This has nothing to do with ZFS. In-kernel btrfs has subvolumes too :)

> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/2456#issuecomment-41848244
