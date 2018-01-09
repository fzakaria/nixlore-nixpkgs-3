From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: inits at 4.3.2
Date: Tue, 09 Jan 2018 07:07:04 +0000
Message-ID: <33633.rc160331138@nixpkgs.nixlore.dev>
In-Reply-To: <33633.patch.a4d529d36f43@nixpkgs.nixlore.dev>
References: <33633@nixpkgs.nixlore.dev> <33633.patch.a4d529d36f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33633#discussion_r160331138
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -0,0 +1,64 @@
> +{ stdenv, fetchurl, makeDesktopItem, makeWrapper
> +, fontconfig, freetype, glib, gtk2
> +, jdk, libX11, libXrender, libXtst, zlib
> +, ... }:

you don't need the ellipsis with pkgs.
