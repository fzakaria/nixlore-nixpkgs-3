From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ckb/ckb-next: 0.2.9 -> 0.3.2, and cleanup
Date: Wed, 08 Aug 2018 03:25:06 +0000
Message-ID: <40043.rc208446229@nixpkgs.nixlore.dev>
In-Reply-To: <40043.patch.7a0d8496537a@nixpkgs.nixlore.dev>
References: <40043@nixpkgs.nixlore.dev> <40043.patch.7a0d8496537a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40043#discussion_r208446229
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
> @@ -1,14 +1,14 @@
> -{ stdenv, fetchFromGitHub, substituteAll, libudev, pkgconfig, qtbase, qmake, zlib, kmod }:
> +{ stdenv, fetchFromGitHub, substituteAll, libudev, pkgconfig, qtbase, cmake, zlib, kmod }:
>  
>  stdenv.mkDerivation rec {
> -  version = "0.2.9";
> +  version = "0.3.0";

`0.3.1` was released meanwhile, if it isn't too much, update and verify it still works (assuming you have the hardware.)
