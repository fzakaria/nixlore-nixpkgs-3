From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminus-font: 4.46 -> 4.47
Date: Wed, 02 Jan 2019 22:06:28 +0000
Message-ID: <53238.rc244868817@nixpkgs.nixlore.dev>
In-Reply-To: <53238.patch.d5dc90c1e1f5@nixpkgs.nixlore.dev>
References: <53238@nixpkgs.nixlore.dev> <53238.patch.d5dc90c1e1f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53238#discussion_r244868817
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/terminus-font/default.nix b/pkgs/data/fonts/terminus-font/default.nix
> @@ -1,26 +1,22 @@
>  { stdenv, fetchurl, python3, bdftopcf, mkfontdir, mkfontscale }:
>  
>  stdenv.mkDerivation rec {
> -  name = "terminus-font-4.46";
> +  name = "terminus-font-4.47";

Why not switch to using `pname` and `version`?
