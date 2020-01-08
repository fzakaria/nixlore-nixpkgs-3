From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivan: add icon and desktop item
Date: Wed, 08 Jan 2020 23:51:23 +0000
Message-ID: <76792.rc364500768@nixpkgs.nixlore.dev>
In-Reply-To: <76792.patch.59a5aecbafa1@nixpkgs.nixlore.dev>
References: <76792@nixpkgs.nixlore.dev> <76792.patch.59a5aecbafa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76792#discussion_r364500768
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ivan/default.nix b/pkgs/games/ivan/default.nix
> @@ -1,4 +1,5 @@
> -{ stdenv, fetchFromGitHub, cmake, pkgconfig, SDL2, SDL2_mixer, alsaLib, libpng, pcre }:
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, SDL2, SDL2_mixer, alsaLib, libpng,
> +pcre, graphicsmagick, makeDesktopItem }:

I think starting with e.g. `, pcre` is the accepted way to continue these lines
