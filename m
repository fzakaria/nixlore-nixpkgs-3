From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.18.28 -> 3.4.5
Date: Mon, 04 Mar 2019 21:59:38 +0000
Message-ID: <56486.rc262262037@nixpkgs.nixlore.dev>
In-Reply-To: <56486.r210389967@nixpkgs.nixlore.dev>
References: <56486@nixpkgs.nixlore.dev> <56486.r210389967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56486#discussion_r262262037
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -85,7 +85,7 @@ stdenv.mkDerivation {
>  
>    meta = {
>      homepage = http://grass.osgeo.org/;
> -    description = "GIS software suite used for geospatial data management and analysis, image processing, graphics and maps production, spatial modeling, and visualization";
> +    description = "A Free and Open Source Geographic Information System";

While this description isn't exactly wrong for GRASS, I think it was the one intended for QGIS, wasn't it?
