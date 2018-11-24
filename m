From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 04:34:15 +0000
Message-ID: <50951.rc236032166@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.39d1108b8066@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.39d1108b8066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236032166
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    six pyshp shapely geos proj numpy
> +
> +    #optional
> +    gdal pillow matplotlib pyepsg pykdtree scipy owslib fiona
> +  ];
> +
> +  meta = with lib; {
> +    description = ''Python package designed for geospatial data processing in

This description can be shortened for brevity.

Something like

"Process geospatial data to create maps and perform analyses"
