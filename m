From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 03 Feb 2015 10:30:57 +0000
Message-ID: <4678.c72628044@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-72628044
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just posted a new article on my site, I found that boot/efi.img needs a label so that it can boot in UEFI.
It boots with all modes. (CDROM, USB, UEFI, Legacy)
http://nixaid.com/usb-bootable-nixos-uefi/
