From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.extraModulePackages = [ pkgs.linuxPackages.nvidia_x11 ] fails to build
Date: Mon, 16 Sep 2019 21:49:06 +0000
Message-ID: <68931.c531971674@nixpkgs.nixlore.dev>
In-Reply-To: <68931@nixpkgs.nixlore.dev>
References: <68931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68931#issuecomment-531971674
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, it appears that
> 
> > extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];
> 
> succeeds. We should probably document that version instead of the former?

It's in the wiki https://nixos.wiki/wiki/Linux_kernel#Custom_kernel_modules
