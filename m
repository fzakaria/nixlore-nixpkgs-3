From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Wed, 25 Mar 2015 12:31:39 +0000
Message-ID: <4678.c86005896@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-86005896
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a brief flash of "isolinux.bin is missing or corrupt". I see the file "/isolinux/isolinux.bin" on the media; it has several bytes on the start different from `${syslinux}/share/syslinux/isolinux.bin`. I tried two drives already, both with 64-bit minimal image.
