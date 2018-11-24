From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 07:26:53 +0000
Message-ID: <50951.rc236034624@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236032087@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236032087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236034624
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

Sorry, I don't get it.
They don't seem sorted to me (nanoleaf was also added at the end; before scour there are two lib's; ...)
What are you suggesting specifically?
