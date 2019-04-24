From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: 0.9.3 -> 1.0
Date: Wed, 24 Apr 2019 14:33:20 +0000
Message-ID: <59973.rc278157269@nixpkgs.nixlore.dev>
In-Reply-To: <59973.rc277202723@nixpkgs.nixlore.dev>
References: <59973@nixpkgs.nixlore.dev> <59973.rc277202723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59973#discussion_r278157269
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -1,27 +1,26 @@
> [...]
>  let
>    dir = "stk-code";
>  
>  in stdenv.mkDerivation rec {
> -  name = "supertuxkart-${version}";
> -
> -  version = "0.9.3";
> +  pname = "supertuxkart";

:+1:
