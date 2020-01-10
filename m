From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: fix on darwin
Date: Fri, 10 Jan 2020 12:43:43 +0000
Message-ID: <77359.rc365216908@nixpkgs.nixlore.dev>
In-Reply-To: <77359.patch.8aa0e2fe1dca@nixpkgs.nixlore.dev>
References: <77359@nixpkgs.nixlore.dev> <77359.patch.8aa0e2fe1dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77359#discussion_r365216908
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,13 +1,14 @@
>  { config, stdenv, lib, fetchurl, boost, cmake, ffmpeg, gettext, glew
>  , ilmbase, libXi, libX11, libXext, libXrender
>  , libjpeg, libpng, libsamplerate, libsndfile
> -, libtiff, libGLU, libGL, openal, opencolorio, openexr, openimageio, openjpeg_1, python3Packages
> +, libtiff, libGLU, libGL, openal, opencolorio, openexr, openimageio, openjpeg, python3Packages

Maybe it is also a time to upgrade to `openimageio2`.
