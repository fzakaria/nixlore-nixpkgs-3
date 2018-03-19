From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Add Rtree library
Date: Mon, 19 Mar 2018 15:03:55 +0000
Message-ID: <36760.rc175467309@nixpkgs.nixlore.dev>
In-Reply-To: <36760.rc175254653@nixpkgs.nixlore.dev>
References: <36760@nixpkgs.nixlore.dev> <36760.rc175254653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36760#discussion_r175467309
X-GitHub-Login: bgamari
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

Really? The library is actually called `Rtree` and I see plenty of other packages whose names reflect their actual capitalization.
