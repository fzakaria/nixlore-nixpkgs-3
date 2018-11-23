From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/bitwig
Date: Fri, 23 Nov 2018 07:56:55 +0000
Message-ID: <50652.rc235863225@nixpkgs.nixlore.dev>
In-Reply-To: <50652.rc235836462@nixpkgs.nixlore.dev>
References: <50652@nixpkgs.nixlore.dev> <50652.rc235836462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50652#discussion_r235863225
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
> @@ -1,7 +1,8 @@
>  { stdenv, fetchurl, fetchpatch, meson, ninja, pkgconfig, yacc, xkeyboard_config, libxcb, libX11, doxygen }:
>  
>  stdenv.mkDerivation rec {
> -  name = "libxkbcommon-0.8.0";
> +  name = "libxkbcommon-${version}";
> +  version = "0.8.0";

DONE :+1:
