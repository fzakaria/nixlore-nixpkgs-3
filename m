From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: init at jul17a
Date: Thu, 06 Jul 2017 07:45:05 +0000
Message-ID: <27138.rc125830938@nixpkgs.nixlore.dev>
In-Reply-To: <27138.rc125829296@nixpkgs.nixlore.dev>
References: <27138@nixpkgs.nixlore.dev> <27138.rc125829296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27138#discussion_r125830938
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gildas/default.nix b/pkgs/applications/science/astronomy/gildas/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, fetchurl, gtk2 , pkgconfig , python27 , gfortran , python27Packages , lesstif , cfitsio , getopt , perl , groff }:
> +
> +stdenv.mkDerivation rec {
> +  version = "feb17d";

I agree that this can break version sorting, but I'm not responsible for the versioning of Gildas... I'll propose a different version number for the nix package so...
