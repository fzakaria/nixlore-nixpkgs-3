From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: init at 5.0.1-svn-r986
Date: Sat, 16 Dec 2017 21:55:45 +0000
Message-ID: <16638.rc157352084@nixpkgs.nixlore.dev>
In-Reply-To: <16638.patch.0253f7eafbec@nixpkgs.nixlore.dev>
References: <16638@nixpkgs.nixlore.dev> <16638.patch.0253f7eafbec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16638#discussion_r157352084
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transgui/default.nix b/pkgs/applications/networking/p2p/transgui/default.nix
> @@ -0,0 +1,70 @@
> +{ stdenv, fetchsvn, pkgconfig, makeDesktopItem, unzip, fpc, lazarus,
> +libX11, glib, gtk, gdk_pixbuf, pango, atk, cairo, openssl }:
> +
> +stdenv.mkDerivation rec {

@RamKromberg Looks like version 5.12.0 has been released on GitHub, see [here](https://github.com/transmission-remote-gui/transgui/releases). I'm unfamiliar with fpc and lazarus. I therefore don't feel confident in updating this, so I was wondering if you could if you have the time and inclination. I use transgui on a regular basis, so I thought it'd be nice if we could ship the latest version. In any case, thank you! :)
