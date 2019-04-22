From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: 0.9.3 -> 1.0
Date: Mon, 22 Apr 2019 04:31:05 +0000
Message-ID: <59973.rc277203846@nixpkgs.nixlore.dev>
In-Reply-To: <59973.rc277202723@nixpkgs.nixlore.dev>
References: <59973@nixpkgs.nixlore.dev> <59973.rc277202723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59973#discussion_r277203846
X-GitHub-Login: teto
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

Name is generated from pname/version
