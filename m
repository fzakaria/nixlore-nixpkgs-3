From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 20:51:59 +0000
Message-ID: <50951.rc236053444@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236052280@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236052280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236053444
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    six pyshp shapely geos proj numpy
> +
> +    # optional
> +    gdal pillow matplotlib pyepsg pykdtree scipy fiona
> +  ] ++ lib.optionals (!isPy37) [ owslib ]; # owslib is broken with python3.7
> +
> +  meta = with lib; {
> +    description = ''Process geospatial data to create maps and perform analyses.'';

Done commas, dot and quotes
