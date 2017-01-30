From: "janisozaur" <janisozaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: init at 0.0.4
Date: Mon, 30 Jan 2017 09:59:21 +0000
Message-ID: <16685.rc98407418@nixpkgs.nixlore.dev>
In-Reply-To: <16685.patch.9073a1161f60@nixpkgs.nixlore.dev>
References: <16685@nixpkgs.nixlore.dev> <16685.patch.9073a1161f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16685#discussion_r98407418
X-GitHub-Login: janisozaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openrct2/engine.nix b/pkgs/games/openrct2/engine.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchurl, cmake, pkgconfig
> +, SDL2, SDL2_ttf, fontconfig, jansson, speexdsp, openssl, curl }:

`libzip` is also required now.
