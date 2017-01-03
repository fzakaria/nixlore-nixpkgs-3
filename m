From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Small improvements to development GHC derivations
Date: Tue, 03 Jan 2017 12:47:56 +0000
Message-ID: <21393.rc94399428@nixpkgs.nixlore.dev>
In-Reply-To: <21393.rc93827887@nixpkgs.nixlore.dev>
References: <21393@nixpkgs.nixlore.dev> <21393.rc93827887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21393#discussion_r94399428
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchgit, bootPkgs, perl, gmp, ncurses, libiconv, binutils, coreutils
> -, autoconf, automake, happy, alex, crossSystem, selfPkgs, cross ? null
> +, autoconf, automake, happy, alex, python3, crossSystem, selfPkgs, cross ? null

It is for the testsuite. There is some more discussion in the other comments.
