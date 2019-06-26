From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] supercollider: 3.9.3 -> 3.10.2
Date: Wed, 26 Jun 2019 16:36:48 +0000
Message-ID: <63812.rc297761615@nixpkgs.nixlore.dev>
In-Reply-To: <63812.patch.58a85eb83a60@nixpkgs.nixlore.dev>
References: <63812@nixpkgs.nixlore.dev> <63812.patch.58a85eb83a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63812#discussion_r297761615
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -1,20 +1,20 @@
>  { stdenv, fetchurl, cmake, pkgconfig, alsaLib
>  , libjack2, libsndfile, fftw, curl, gcc
> -, libXt, qtbase, qttools, qtwebkit, readline
> -, useSCEL ? false, emacs
> +, libXt, qtbase, qttools, qtwebkit, qtwebengine

We probably don't need `qtwebkit` anymore. The `qtwebengine` replaces it.
