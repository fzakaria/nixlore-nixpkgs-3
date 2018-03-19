From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Add Rtree library
Date: Mon, 19 Mar 2018 15:07:31 +0000
Message-ID: <36760.rc175468583@nixpkgs.nixlore.dev>
In-Reply-To: <36760.rc175254653@nixpkgs.nixlore.dev>
References: <36760@nixpkgs.nixlore.dev> <36760.rc175254653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36760#discussion_r175468583
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21125,6 +21125,8 @@ EOF
>    wsproto = callPackage ../development/python-modules/wsproto { };
>  
>    h11 = callPackage ../development/python-modules/h11 { };
> +
> +  Rtree = callPackage ../development/python-modules/Rtree { inherit (pkgs) libspatialindex; };

I prefer lowercase, but I think it's up to you.
However, plaese try to stick with the alphabetical ordering of `python-packages.nix`.
