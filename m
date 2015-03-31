From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 31 Mar 2015 07:54:38 +0000
Message-ID: <4678.c87986130@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-87986130
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the two USB disks on an UEFI system now, and it failed (just black screen). Note that one of the images linked above did work on that machine before, just as it did on my main notebook where it fails now. (I'm sorry for my slow latency these weeks.)

EDIT: after the first failures, I was testing the parent of the commit you did  https://github.com/NixOS/nixpkgs/commit/1d649edf2b to rule out an error in the last one (I didn't find that likely and now that commit was picked to master).
