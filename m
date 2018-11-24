From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 08:00:46 +0000
Message-ID: <50951.rc236035421@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236032087@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236032087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236035421
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4998,6 +4998,18 @@ in {
>  
>    nanoleaf = callPackage ../development/python-modules/nanoleaf { };
>  
> +  affine = callPackage ../development/python-modules/affine { };

Sure, I'll try, but again, they sorting restarts several times throughout the file.
Let's see :)
