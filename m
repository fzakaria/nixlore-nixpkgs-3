From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: 0.14.3 -> 0.15.0
Date: Thu, 22 Dec 2016 01:15:40 +0000
Message-ID: <21271.rc93551415@nixpkgs.nixlore.dev>
In-Reply-To: <21271.rc92979247@nixpkgs.nixlore.dev>
References: <21271@nixpkgs.nixlore.dev> <21271.rc92979247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21271#discussion_r93551415
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
> @@ -1,20 +1,22 @@
>  { stdenv, fetchurl, cmake, freetype, libpng, mesa, gettext, openssl, perl, libiconv
>  , qtscript, qtserialport, qttools, makeQtWrapper
> +, qtmultimedia
>  }:
>  
>  stdenv.mkDerivation rec {
> -  name = "stellarium-0.14.3";
> +  name = "stellarium";

I manually fixed this issue when applying this patch.
