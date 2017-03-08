From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: use GHCJS to build Setup.hs for GHCJS packages
Date: Wed, 08 Mar 2017 12:45:36 +0000
Message-ID: <23614.rc104908956@nixpkgs.nixlore.dev>
In-Reply-To: <23614.rc104866441@nixpkgs.nixlore.dev>
References: <23614@nixpkgs.nixlore.dev> <23614.rc104866441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23614#discussion_r104908956
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchurl, ghc, pkgconfig, glibcLocales, coreutils, gnugrep, gnused
> -, jailbreak-cabal, hscolour, cpphs, nodePackages
> +, jailbreak-cabal, hscolour, cpphs, bash, nodejs

Indeed, this was from a previous iteration, where I used bash in the .jsexe wrappers.
