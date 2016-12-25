From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Small improvements to development GHC derivations
Date: Sun, 25 Dec 2016 11:55:29 +0000
Message-ID: <21393.rc93827904@nixpkgs.nixlore.dev>
In-Reply-To: <21393.patch.9f7c7405fbaf@nixpkgs.nixlore.dev>
References: <21393@nixpkgs.nixlore.dev> <21393.patch.9f7c7405fbaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21393#discussion_r93827904
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/nokinds.nix b/pkgs/development/compilers/ghc/nokinds.nix
> @@ -1,83 +0,0 @@
> -{ stdenv, fetchgit, bootPkgs, perl, gmp, ncurses, libiconv, autoconf, automake, happy, alex }:

If you remove the compiler, please remove the corresponding package set from `pkgs/top-level/haskell-packages.nix`, too.
