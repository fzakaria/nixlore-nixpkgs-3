From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-less profile/module in nixpkgs/nixos?
Date: Fri, 19 Jan 2018 12:59:05 +0000
Message-ID: <33940.c358959790@nixpkgs.nixlore.dev>
In-Reply-To: <33940@nixpkgs.nixlore.dev>
References: <33940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33940#issuecomment-358959790
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Instead of having `nixos-rebuild` do all the things NixOS's `nixos-rebuild` does and break the bootability of its slightly different sibling by regenerating the wrong boot menu entry, we make `nixos-rebuild` do only the rebuild. The rest of it is handled with a separate tool that knows about both ways of doing boot things.

Does it allow different systems to be in different profiles (i.e. not `system`)? Is it easy to use SLNOS with Nixpkgs master for simple packages? (Alternatively: will patches for that be accepted?) Because I run a system of custom bootscripts, sinit and really weird way of launching stuff like `agetty`; I want Nixpkgs master branch for packages, and I want stuff like CUPS launcher from something Nix-based, and SLNOS sounds like a better service-set upstream for my needs.
