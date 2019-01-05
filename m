From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scribus: Add an icon
Date: Sat, 05 Jan 2019 23:46:08 +0000
Message-ID: <53456.rc245491986@nixpkgs.nixlore.dev>
In-Reply-To: <53456.rc245491555@nixpkgs.nixlore.dev>
References: <53456@nixpkgs.nixlore.dev> <53456.rc245491555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53456#discussion_r245491986
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/default.nix b/pkgs/applications/office/scribus/default.nix
> @@ -1,8 +1,9 @@
>  { stdenv, fetchurl, pkgconfig, freetype, lcms, libtiff, libxml2
>  , libart_lgpl, qt4, python2, cups, fontconfig, libjpeg
> -, zlib, libpng, xorg, cairo, podofo, aspell, boost, cmake }:
> +, zlib, libpng, xorg, cairo, podofo, aspell, boost, cmake, imagemagick }:
>  
>  let
> +  icon = ./icon.svg;

No, the original SVG file is [here](http://linux.hanski.info/static/scribus_promotion/scribus-icon2.svg), but it is not square nor centered so I’ve edited it. If you know how we can script that on the SVG file or when converting it to PNG we are good, but else we need to use this custom file.
