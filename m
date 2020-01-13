From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: provide python3Packages.yoda
Date: Mon, 13 Jan 2020 21:21:42 +0000
Message-ID: <77642.rc366034611@nixpkgs.nixlore.dev>
In-Reply-To: <77642.rc366023123@nixpkgs.nixlore.dev>
References: <77642@nixpkgs.nixlore.dev> <77642.rc366023123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77642#discussion_r366034611
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, python2Packages, root, makeWrapper, zlib, withRootSupport ? false }:
> +{ stdenv, fetchurl, pythonPackages, root, makeWrapper, zlib, withRootSupport ? false }:

I will be switching `yoda` to use `python3` by default, but that, probably, can not be done until I get `rivet` version 3 working.
