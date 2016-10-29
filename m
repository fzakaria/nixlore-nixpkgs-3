From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sat, 29 Oct 2016 17:31:55 +0000
Message-ID: <19973.rc85644703@nixpkgs.nixlore.dev>
In-Reply-To: <19973.rc85644346@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev> <19973.rc85644346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#discussion_r85644703
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v4.nix b/pkgs/development/web/nodejs/v4.nix
> @@ -1,6 +1,8 @@
>  { stdenv, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
>  , pkgconfig, runCommand, which, libtool
>  , callPackage
> +, withoutNpm ? true

Indeed! Sorry, sloppy work by me tonight. Going back and forth between laptop and my 5yo .. ;)
