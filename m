From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsarchiver: init at 0.8.5
Date: Mon, 24 Dec 2018 08:42:43 +0000
Message-ID: <52737.rc243800197@nixpkgs.nixlore.dev>
In-Reply-To: <52737.rc243778251@nixpkgs.nixlore.dev>
References: <52737@nixpkgs.nixlore.dev> <52737.rc243778251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52737#discussion_r243800197
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/fsarchiver/default.nix b/pkgs/tools/archivers/fsarchiver/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
> +, zlib, bzip2, lzma, lzo, lz4, zstd, xz
> +, libgcrypt, e2fsprogs, utillinux, libgpgerror }:
> +
> +let
> +  version = "0.8.5";
> +
> +in stdenv.mkDerivation rec {

Because I idn't know that it wasn't needed if you had a let-block. Removed now.
