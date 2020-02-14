From: "brano543" <brano543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] corrected postgresql support for gdal 3.0+
Date: Fri, 14 Feb 2020 19:48:39 +0000
Message-ID: <80127.rc379614210@nixpkgs.nixlore.dev>
In-Reply-To: <80127.rc379581263@nixpkgs.nixlore.dev>
References: <80127@nixpkgs.nixlore.dev> <80127.rc379581263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80127#discussion_r379614210
X-GitHub-Login: brano543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -2,7 +2,7 @@
>  , postgresql, libmysqlclient, libgeotiff, pythonPackages, proj, geos, openssl
>  , libpng, sqlite, libspatialite, poppler, hdf4, qhull, giflib, expat
>  , libiconv, libxml2, autoreconfHook
> -, netcdfSupport ? true, netcdf, hdf5, curl
> +, netcdfSupport ? true, netcdf, hdf5, curl, pkg-config

I have corrected this mistake.
