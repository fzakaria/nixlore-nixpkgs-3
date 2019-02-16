From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Sat, 16 Feb 2019 03:05:08 +0000
Message-ID: <55490.rc257443420@nixpkgs.nixlore.dev>
In-Reply-To: <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev> <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r257443420
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/t4kcommon/default.nix b/pkgs/games/t4kcommon/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, SDL, SDL_image, SDL_mixer, SDL_net, SDL_ttf, libpng, librsvg, libxml2 }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.1.1";
> +  name = "t4kcommon-${version}";

```suggestion
  pname = "t4kcommon";
```
