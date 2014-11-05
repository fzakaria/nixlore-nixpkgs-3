From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Wed, 05 Nov 2014 12:21:33 +0000
Message-ID: <4678.c61799299@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-61799299
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I wrote nixos-graphical-14.11pre52161.96cacf0-x86_64-linux.iso to a
USB stick and OS X no longer recognized it as a valid drive (annoying
popup) but it did boot cleanly. (Using the macbook trackpad under X is
terrible btw, can we do something about that?)

Note that nixos-graphical-14.11pre52161.96cacf0-x86_64-linux.iso is also
not mountable under OS X, I presume that it is a hybrid ISO and OS X
doesn't like it. The version I tried
before, nixos-graphical-14.11pre51870.754878a-x86_64-linux.iso, can be
opened under OS X but doesn't boot from USB.

@edolstra, you don't have to write the image to a stick, if you have a FAT
formatted stick (not ExFAT) you can just drag&drop the contents of the ISO
on it and it will work on UEFI systems.
