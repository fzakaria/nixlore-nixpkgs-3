From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: patch for many CVEs
Date: Thu, 20 Oct 2016 15:28:35 +0000
Message-ID: <19710.rc84309238@nixpkgs.nixlore.dev>
In-Reply-To: <19710.patch.d3bda9b6f19d@nixpkgs.nixlore.dev>
References: <19710@nixpkgs.nixlore.dev> <19710.patch.d3bda9b6f19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19710#discussion_r84309238
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, pkgconfig, zlib, libjpeg, xz }:
> +{ stdenv, fetchurl, fetchpatch, pkgconfig, zlib, libjpeg, xz }:

Is `fetchpatch` new? I've never seen it used...
