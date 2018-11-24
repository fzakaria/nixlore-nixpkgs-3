From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 07:55:33 +0000
Message-ID: <50951.rc236035316@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236032087@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236032087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236035316
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4998,6 +4998,18 @@ in {
>  
>    nanoleaf = callPackage ../development/python-modules/nanoleaf { };
>  
> +  affine = callPackage ../development/python-modules/affine { };

Can you try to sort these through the entirety of this file as alphabetical as you can?

Currently you've just alphabetically sorted the packages you've added at the very end of the file, which is not what we want.
