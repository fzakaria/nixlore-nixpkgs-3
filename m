From: "demyanrogozhin" <demyanrogozhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 0.17.1.2 -> 0.18.1.3
Date: Sat, 31 Aug 2019 18:19:07 +0000
Message-ID: <67799.rc319732459@nixpkgs.nixlore.dev>
In-Reply-To: <67799.rc319710938@nixpkgs.nixlore.dev>
References: <67799@nixpkgs.nixlore.dev> <67799.rc319710938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67799#discussion_r319732459
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/particl/particl-core.nix b/pkgs/applications/blockchains/particl/particl-core.nix
> @@ -1,51 +1,47 @@
> [...]
> -}:
> +{ stdenv, fetchFromGitHub, autoreconfHook, boost, db48, fetchurl, libevent
> +, miniupnpc, openssl, pkgconfig, zeromq, zlib, unixtools, python3 }:
>  
>  with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
>    name = "particl-core-${version}";

fixed conflicts with master, @disassembler please review again
