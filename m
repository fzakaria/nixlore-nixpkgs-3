From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HOTFIX: Do not allow GRUB re-installs at the moment!
Date: Wed, 08 Jul 2015 17:29:42 +0000
Message-ID: <8710.c119671160@nixpkgs.nixlore.dev>
In-Reply-To: <8710@nixpkgs.nixlore.dev>
References: <8710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8710#issuecomment-119671160
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be fixed in master, try deleting /boot/boot and forcing a
reinstall.

On Wed, Jul 8, 2015, 10:28 ts468 notifications@github.com wrote:

> I think grub configuration is split over two directories:
> /boot/grub/grub.cfg
> /boot/boot/grub/...
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8710#issuecomment-119670869.
