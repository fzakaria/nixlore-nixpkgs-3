From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation failure on nixos-graphical-19.09.840.8bf142e001b-x86_64-linux.iso
Date: Fri, 15 May 2020 22:02:55 +0000
Message-ID: <71425.c629518775@nixpkgs.nixlore.dev>
In-Reply-To: <71425@nixpkgs.nixlore.dev>
References: <71425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71425#issuecomment-629518775
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed if set
> boot.loader.efi.canTouchEfiVariables = false;
> 
> Installation is successful.

Thanks! Worked for me, too. I think that was because I hadn't booted the installer in UEFI mode.
