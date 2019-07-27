From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Sat, 27 Jul 2019 13:59:35 +0000
Message-ID: <64891.rc307966047@nixpkgs.nixlore.dev>
In-Reply-To: <64891.rc307961568@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.rc307961568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r307966047
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/web-media-controller/default.nix b/pkgs/applications/misc/web-media-controller/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, glib, pcre, json-glib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wmc-mpris";
> +  name = "${pname}-unstable";

You commited this as `2019-04-12-unstable` instead of  `unstable-2019-04-12`. By doing that it would be part of the version.

Probably should fix the date also https://github.com/f1u77y/wmc-mpris/commit/3b92847c576662732984ad791d6c7899a39f7787
