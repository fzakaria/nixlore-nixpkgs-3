From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Wed, 05 Nov 2014 06:42:05 +0000
Message-ID: <4678.c61766198@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-61766198
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden What Macbook Air did you test this on? I have a 4.2 and if I simply write the iso to a usb stick, I get a usb stick that indeed shows up as NIXOS_ISO when I plug it in while OS X is running, but it doesn't show up in the EFI boot list.
When I copy the files to a ExFAT usb stick it does show up in the boot list but stage1 fails to find squashfs.
