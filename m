From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mednafen: 0.9.47 -> 0.9.48, disable PIC, unversioned docs
Date: Wed, 27 Sep 2017 21:40:52 +0000
Message-ID: <29863.rc141475950@nixpkgs.nixlore.dev>
In-Reply-To: <29863.rc141475151@nixpkgs.nixlore.dev>
References: <29863@nixpkgs.nixlore.dev> <29863.rc141475151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29863#discussion_r141475950
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mednafen/default.nix b/pkgs/misc/emulators/mednafen/default.nix
> @@ -1,36 +1,30 @@
> -{ stdenv, fetchurl, pkgconfig
> -, libX11, mesa, freeglut
> -, libjack2, libcdio, libsndfile, libsamplerate
> -, SDL, SDL_net, zlib
> -}:
> +{ stdenv, fetchurl, pkgconfig, libX11, mesa, freeglut, libjack2,
> +, libcdio, libsndfile, libsamplerate, SDL, SDL_net, zlib }:

Made a last-minute change, sorry about that. Fixed now.
