From: "fragamus" <fragamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] hmetis package
Date: Sun, 01 Jul 2018 06:21:33 +0000
Message-ID: <42745.rc199339453@nixpkgs.nixlore.dev>
In-Reply-To: <42745.rc198999727@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev> <42745.rc198999727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745#discussion_r199339453
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, patchelf }:
> +
> +stdenv.mkDerivation rec {
> +  name = "hmetis-${version}-i686";

done
