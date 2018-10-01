From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Mon, 01 Oct 2018 20:40:47 +0000
Message-ID: <47610.rc221749384@nixpkgs.nixlore.dev>
In-Reply-To: <47610.rc221729395@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev> <47610.rc221729395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#discussion_r221749384
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
> @@ -1,14 +1,63 @@
> -{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, parallel, sassc, inkscape, libxml2, glib, gdk_pixbuf, librsvg, gtk-engine-murrine, gnome3 }:
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, parallel, sassc, inkscape
> +, libxml2, glib, gdk_pixbuf, librsvg, gtk-engine-murrine, gnome3
>  
> -stdenv.mkDerivation rec {
> +, # Enable Gnome Shell support

Yeah there is a lot of weird formatting in the repo and since we don't have a comprehensive style guide I can only review based on my personal preference. I try not to block merging on that though.

We really should have a style guide, I just don't want to be the one that leads the bikeshed.
