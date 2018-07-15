From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sun, 15 Jul 2018 20:21:10 +0000
Message-ID: <33686.c405115594@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-405115594
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing much really, though I'd love it if people could test on real-world hardware *especially if they have picky hardware*.

Here's a list of things that may be good to check:

* * *

#### HiDPI

Both checking how GRUB looks, and the hidpi helper options in the accessibility menus.

 * [x] HiDPI options  on modern laptops like the fancy new XPSes
 * [ ] HiDPI options on modern macbooks (those already supported by grub)

#### Serial

 * [ ] Real hardware serial for UEFI

#### Weird hardware?

 * Had issues with some bootloaders? please try!

* * *

Though, I don't really have any hopes to see them all tested, I mean, I'd like to have a head count of everyone that booted it on real hardware, then a head count for those that booted it on MBR and then UEFI virtual machines.

So, it's probably good to be merged, if the code quality here is fine.
