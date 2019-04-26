From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GeoGebra: 472 -> 535
Date: Fri, 26 Apr 2019 17:45:18 +0000
Message-ID: <60272.rc279043639@nixpkgs.nixlore.dev>
In-Reply-To: <60272.patch.cde056922aee@nixpkgs.nixlore.dev>
References: <60272@nixpkgs.nixlore.dev> <60272.patch.cde056922aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60272#discussion_r279043639
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
> @@ -2,7 +2,7 @@
>  
>  stdenv.mkDerivation rec {
>    name = "geogebra-${version}";
> -  version = "5-0-472-0";
> +  version = "5-0-535-0";

I would expect the SHA256 hash to change with a new version as well?
