From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a nix module for AMD Hybrid Graphics
Date: Wed, 20 Nov 2013 20:24:25 +0000
Message-ID: <1251.c28927359@nixpkgs.nixlore.dev>
In-Reply-To: <1251@nixpkgs.nixlore.dev>
References: <1251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1251#issuecomment-28927359
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that kernel 3.12 takes care of this by itself.
In my case (intel 2nd gen + nvidia GT 550m) this works, but somehow
screws up my hibernate/suspend, so I keep using the previous method for
now (it still works).

"William A. Kennington III" notifications@github.com writes:

> We already have a module to handle nvidia optimus and bumblebee. This is a similar service but for amd / intel hybrid graphics.
> 
> Adds `services.amdHybridGraphics.disable` to nixos
> You can merge this Pull Request by running:
> 
>   git pull https://github.com/wkennington/nixpkgs amd
> 
> Or you can view, comment on it, or merge it online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/1251
> 
> -- Commit Summary --
> - Add a nix module for AMD Hybrid Graphics
> 
> -- File Changes --
> 
> ```
> M nixos/modules/module-list.nix (1)
> A nixos/modules/services/hardware/amd-hybrid-graphics.nix (39)
> ```
> 
> -- Patch Links --
> 
> https://github.com/NixOS/nixpkgs/pull/1251.patch
> https://github.com/NixOS/nixpkgs/pull/1251.diff
