From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoscope: 77 -> 85
Date: Mon, 04 Sep 2017 23:41:56 +0000
Message-ID: <28785.rc136876649@nixpkgs.nixlore.dev>
In-Reply-To: <28785.patch.60251c192cad@nixpkgs.nixlore.dev>
References: <28785@nixpkgs.nixlore.dev> <28785.patch.60251c192cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28785#discussion_r136876649
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -1,25 +1,24 @@
> -{ lib, stdenv, fetchgit, fetchpatch, python3, docutils
> +{ lib, stdenv, fetchgit, fetchpatch, python3Packages, docutils
>  , acl, binutils, bzip2, cbfstool, cdrkit, colord, cpio, diffutils, e2fsprogs, file, fpc, gettext, ghc
>  , gnupg1, gzip, jdk, libcaca, mono, pdftk, poppler_utils, sng, sqlite, squashfsTools, unzip, vim, xz

I think you meant to replace `vim` -> `xxd` (otherwise the reference to `xxd` below doesn't work).
