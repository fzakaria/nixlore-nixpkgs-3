From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyupdate: init at 0.2.16
Date: Wed, 21 Nov 2018 13:23:27 +0000
Message-ID: <50817.rc235384440@nixpkgs.nixlore.dev>
In-Reply-To: <50817.patch.f2255485b336@nixpkgs.nixlore.dev>
References: <50817@nixpkgs.nixlore.dev> <50817.patch.f2255485b336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50817#discussion_r235384440
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -196,7 +196,7 @@ in {
>  
>    astropy = callPackage ../development/python-modules/astropy { };
>  
> -  astroquery = callPackage ../development/python-modules/astroquery { }; 
> +  astroquery = callPackage ../development/python-modules/astroquery { };

Please remove this change
