From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Thu, 29 Jan 2015 11:04:44 +0000
Message-ID: <4678.c72007088@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-72007088
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it on hardware I have available here (laptop and desktop). I've
included unit-tests that check whether multi-user.target is reached in qemu
when the ISO is used as a USB thumbdrive, a CD-rom drive, on a UEFI system,
a legacy bios system, on a 32bit system and a 64bit system. I've also
manually checked whether unetbootin works on real hardware and qemu. More
real hardware tests are really most preferable though, so please give it a
go!

On Wed, Jan 28, 2015 at 10:50 PM, Domen Kožar notifications@github.com
wrote:

> This is awesome, did anyone run the tests and see if the live cd boot
> works as a basic test?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-71923807.
