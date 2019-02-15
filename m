From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Fri, 15 Feb 2019 02:33:40 +0000
Message-ID: <55490.rc257087396@nixpkgs.nixlore.dev>
In-Reply-To: <55490.rc255310699@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev> <55490.rc255310699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r257087396
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tuxtyping/default.nix b/pkgs/games/tuxtyping/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv , fetchurl, pkgconfig, SDL, SDL_image, SDL_mixer, SDL_ttf, librsvg }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.8.0";
> +  name = "tux-type-${version}";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/tuxtype/files/tuxtype-source/TuxType%20${version}%20-%20Source/tuxtype_w_fonts-${version}.tar.gz/download";

1.8.3 is the upstream release, dash releases are just packaging changes.
