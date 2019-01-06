From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scribus: Add an icon
Date: Sun, 06 Jan 2019 12:07:24 +0000
Message-ID: <53456.rc245506072@nixpkgs.nixlore.dev>
In-Reply-To: <53456.rc245491555@nixpkgs.nixlore.dev>
References: <53456@nixpkgs.nixlore.dev> <53456.rc245491555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53456#discussion_r245506072
X-GitHub-Login: erictapen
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

How about supplying icon.svg as a gist? This way it would not pollute the Nixpkgs source.
