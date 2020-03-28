From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iso-image: normalize volumeID
Date: Sat, 28 Mar 2020 01:12:24 +0000
Message-ID: <83551.rc399599807@nixpkgs.nixlore.dev>
In-Reply-To: <83551.rc399594410@nixpkgs.nixlore.dev>
References: <83551@nixpkgs.nixlore.dev> <83551.rc399594410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83551#discussion_r399599807
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
> @@ -3,5 +3,7 @@
>  {
>    imports = [ ./installation-cd-graphical-plasma5.nix ];
>  
> +  isoImage.edition = "plasma5-new-kernel";

I did https://github.com/NixOS/nixpkgs/pull/83551/commits/3e028d221113f5118f2543183f76c0c76989404d
