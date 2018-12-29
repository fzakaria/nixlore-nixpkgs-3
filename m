From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.0.5 -> 1.1.2
Date: Sat, 29 Dec 2018 23:36:21 +0000
Message-ID: <52754.rc244519370@nixpkgs.nixlore.dev>
In-Reply-To: <52754.rc243855845@nixpkgs.nixlore.dev>
References: <52754@nixpkgs.nixlore.dev> <52754.rc243855845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52754#discussion_r244519370
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
> @@ -1,15 +1,15 @@
>  { stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, libxml2, xdg-desktop-portal, gtk3, glib }:
>  
>  let
> -  version = "1.0.2";
> +  version = "1.1.0";
>  in stdenv.mkDerivation rec {

If schemas are not available, the program will crash.
