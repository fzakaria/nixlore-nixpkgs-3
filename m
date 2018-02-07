From: "bluetech" <bluetech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libxkbcommon:_0.7.2_=E2=86=92_0.8.0?=
Date: Wed, 07 Feb 2018 09:12:13 +0000
Message-ID: <34429.rc166555706@nixpkgs.nixlore.dev>
In-Reply-To: <34429.patch.2c59b40de4cd@nixpkgs.nixlore.dev>
References: <34429@nixpkgs.nixlore.dev> <34429.patch.2c59b40de4cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34429#discussion_r166555706
X-GitHub-Login: bluetech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
> @@ -1,30 +1,27 @@
> [...]
> +{ stdenv, fetchurl, meson, ninja, pkgconfig, yacc, xkeyboard_config, libxcb, libX11, doxygen }:
>  
>  stdenv.mkDerivation rec {
> -  name = "libxkbcommon-0.7.2";
> +  name = "libxkbcommon-0.8.0";
>  
>    src = fetchurl {
>      url = "http://xkbcommon.org/download/${name}.tar.xz";

This can be changed to https also.
