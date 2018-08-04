From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various elementary necessaries
Date: Sat, 04 Aug 2018 21:34:05 +0000
Message-ID: <44471.rc207720125@nixpkgs.nixlore.dev>
In-Reply-To: <44471.patch.7f57ebd2c4d9@nixpkgs.nixlore.dev>
References: <44471@nixpkgs.nixlore.dev> <44471.patch.7f57ebd2c4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44471#discussion_r207720125
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunity/default.nix b/pkgs/development/libraries/libunity/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, fetchurl, pkgconfig, automake, autoconf, libtool
> +, glib, vala, dee, gobjectIntrospection, libdbusmenu-glib
> +, gtk3, intltool, gnome-common, python3, icu }:
> +
> +stdenv.mkDerivation rec {
> +  name = "libunity";

oops
