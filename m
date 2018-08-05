From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 15:49:52 +0000
Message-ID: <44446.rc207740705@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.0b488f49fdc2@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.0b488f49fdc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207740705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchurl, pcre, libxslt, groff, ncurses, pkgconfig, readline, libedit
> -, python, pythonPackages, makeWrapper }:
> +, python2, python2Packages, makeWrapper }:

`python2` only
