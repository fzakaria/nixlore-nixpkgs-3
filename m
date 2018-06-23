From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sat, 23 Jun 2018 14:17:49 +0000
Message-ID: <42122.rc197613259@nixpkgs.nixlore.dev>
In-Reply-To: <42122.rc197612859@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.rc197612859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r197613259
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/skribilo/default.nix b/pkgs/tools/typesetting/skribilo/default.nix
> @@ -0,0 +1,58 @@
> +{ stdenv, fetchurl, pkgconfig, gettext
> +, guile, guile-reader, guile-lib
> +, ploticus, imagemagick
> +, ghostscript, transfig
> +, enableEmacs? false, emacs? null

Scheme muscle memory :)
