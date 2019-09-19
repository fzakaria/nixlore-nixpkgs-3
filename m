From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djview: adopt, upd {descriptions, to qt5}, add features
Date: Thu, 19 Sep 2019 11:48:33 +0000
Message-ID: <69061.rc326130473@nixpkgs.nixlore.dev>
In-Reply-To: <69061.rc325990802@nixpkgs.nixlore.dev>
References: <69061@nixpkgs.nixlore.dev> <69061.rc325990802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69061#discussion_r326130473
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djview/default.nix b/pkgs/applications/graphics/djview/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchurl, pkgconfig
> -, djvulibre, qt4, xorg, libtiff
> +, djvulibre, qtbase, qttools, xorg, libtiff
>  , darwin }:
>  
>  stdenv.mkDerivation rec {

Thank you.
Done.
