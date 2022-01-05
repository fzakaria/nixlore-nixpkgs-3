From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Wed, 05 Jan 2022 13:19:46 +0000
Message-ID: <63708.c1005679150@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-1005679150
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > https://xanmod.org/ Here's a kernel currently being built for NixOS with some clearlinux patches and other goodies. I intend to test Anbox with this kernel soon-ish
> > `boot.kernelPackages = with pkgs.linuxKernel.packages; linux_xanmod;`
> 
> Small nitpick but the expression can be slightly simplified to `boot.kernelPackages = pkgs.linuxPackages_xanmod;` I've been using it with great success! :) 

Sure, but then you can't find it by searching on https://search.nixos.org which is something i value higher than character count.
