From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mesa: 19.2.1 -> 19.2.3 (and associated fixes)
Date: Thu, 07 Nov 2019 20:52:40 +0000
Message-ID: <72999.rc343868531@nixpkgs.nixlore.dev>
In-Reply-To: <72999.patch.a6929e9ff3f8@nixpkgs.nixlore.dev>
References: <72999@nixpkgs.nixlore.dev> <72999.patch.a6929e9ff3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72999#discussion_r343868531
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -2691,13 +2691,23 @@ lib.makeScope newScope (self: with self; {
>      meta.platforms = stdenv.lib.platforms.unix;
>    }) {};
>  
> -  xorgserver = callPackage ({ stdenv, pkgconfig, fetchurl, xorgproto, openssl, libX11, libXau, libXaw, libxcb, xcbutil, xcbutilwm, xcbutilimage, xcbutilkeysyms, xcbutilrenderutil, libXdmcp, libXfixes, libxkbfile, libXmu, libXpm, libXrender, libXres, libXt }: stdenv.mkDerivation {

This file is generated, so you need to move your changes into `overrides.nix` in the same directory.
