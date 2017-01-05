From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Darwin gtk2/pygtk quartz backend
Date: Thu, 05 Jan 2017 23:34:18 +0000
Message-ID: <21382.rc94875298@nixpkgs.nixlore.dev>
In-Reply-To: <21382.patch.0f67005c4a26@nixpkgs.nixlore.dev>
References: <21382@nixpkgs.nixlore.dev> <21382.patch.0f67005c4a26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21382#discussion_r94875298
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchurl, pkgconfig, glib, gdk_pixbuf, pango, cairo, libxml2, libgsf
> -, bzip2, libcroco, libintlOrEmpty
> +, bzip2, libcroco, libintlOrEmpty, darwin

This shouldn't be needed.
