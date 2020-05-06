From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Wed, 06 May 2020 11:17:59 +0000
Message-ID: <86843.rc420714084@nixpkgs.nixlore.dev>
In-Reply-To: <86843.patch.9456522528a1@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev> <86843.patch.9456522528a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#discussion_r420714084
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/bootstrap.nix b/pkgs/development/compilers/gambit/bootstrap.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, fetchurl, autoconf, gcc, coreutils, ... }:
> +{ gccStdenv, lib, fetchurl, autoconf, gcc, coreutils, ... }:

`gccStdenv` is for Darwin reasons, right?

(I mean that the orher source file has a detailed comment, and maybe here there could be a reference to this comment)
