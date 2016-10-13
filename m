From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install NixOS on Thinkpad x1 carbon
Date: Thu, 13 Oct 2016 13:22:51 +0000
Message-ID: <19440.c253511416@nixpkgs.nixlore.dev>
In-Reply-To: <19440@nixpkgs.nixlore.dev>
References: <19440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19440#issuecomment-253511416
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't done much with EFI since I setup my laptop ages ago...

And for that I wanted an EFI partition to hold my boot stuff, and I setup things using efibootmgr .... no grub involved.

You certainly shouldn't need 512MB for the BIOS boot data for grub--512 is more like what you'd want for an EFI partition (as you had it).

I don't remember how grub and EFI are supposed to be used together, not sure I can help with that, sorry!

(And I have no experience setting up a NixOS install using EFI... yet! 😁 )
