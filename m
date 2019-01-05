From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scribus: Add an icon
Date: Sat, 05 Jan 2019 23:21:07 +0000
Message-ID: <53456.rc245491555@nixpkgs.nixlore.dev>
In-Reply-To: <53456.patch.d314a705152a@nixpkgs.nixlore.dev>
References: <53456@nixpkgs.nixlore.dev> <53456.patch.d314a705152a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53456#discussion_r245491555
X-GitHub-Login: matthewbauer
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

Can we download this from somewhere? Ideally it would be included in the the src
