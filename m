From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: init at 2.80
Date: Mon, 17 Jul 2017 11:33:26 +0000
Message-ID: <27031.rc127684722@nixpkgs.nixlore.dev>
In-Reply-To: <27031.rc127636416@nixpkgs.nixlore.dev>
References: <27031@nixpkgs.nixlore.dev> <27031.rc127636416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27031#discussion_r127684722
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18255,6 +18255,8 @@ with pkgs;
>  
>    cups-bjnp = callPackage ../misc/cups/drivers/cups-bjnp { };
>  
> +  cnijfilter = callPackage_i686 ../misc/cups/drivers/cnijfilter { };

Good point, will do so and push a new version in the next couple of days.
