From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Small improvements to development GHC derivations
Date: Sun, 25 Dec 2016 11:53:54 +0000
Message-ID: <21393.rc93827887@nixpkgs.nixlore.dev>
In-Reply-To: <21393.patch.4541b1090491@nixpkgs.nixlore.dev>
References: <21393@nixpkgs.nixlore.dev> <21393.patch.4541b1090491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21393#discussion_r93827887
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchgit, bootPkgs, perl, gmp, ncurses, libiconv, binutils, coreutils
> -, autoconf, automake, happy, alex, crossSystem, selfPkgs, cross ? null
> +, autoconf, automake, happy, alex, python3, crossSystem, selfPkgs, cross ? null

Why is python3 required? It might be a good idea to explain that change in the commit message.
