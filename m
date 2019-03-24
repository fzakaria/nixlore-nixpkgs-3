From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcaca: make x11 optional, disabled on darwin
Date: Sun, 24 Mar 2019 02:12:21 +0000
Message-ID: <57687.rc268415891@nixpkgs.nixlore.dev>
In-Reply-To: <57687.patch.3152d499a9ad@nixpkgs.nixlore.dev>
References: <57687@nixpkgs.nixlore.dev> <57687.patch.3152d499a9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57687#discussion_r268415891
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcaca/default.nix b/pkgs/development/libraries/libcaca/default.nix
> @@ -1,4 +1,6 @@
> -{ stdenv, fetchurl, ncurses, zlib, imlib2, pkgconfig, libX11, libXext }:
> +{ stdenv, pkgs, fetchurl, ncurses, zlib, pkgconfig, imlib2-nox

Please remove pkgs.
