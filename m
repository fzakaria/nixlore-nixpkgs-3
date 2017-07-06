From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: init at jul17a
Date: Thu, 06 Jul 2017 07:34:31 +0000
Message-ID: <27138.rc125829296@nixpkgs.nixlore.dev>
In-Reply-To: <27138.patch.97fb842629c8@nixpkgs.nixlore.dev>
References: <27138@nixpkgs.nixlore.dev> <27138.patch.97fb842629c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27138#discussion_r125829296
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gildas/default.nix b/pkgs/applications/science/astronomy/gildas/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, fetchurl, gtk2 , pkgconfig , python27 , gfortran , python27Packages , lesstif , cfitsio , getopt , perl , groff }:
> +
> +stdenv.mkDerivation rec {
> +  version = "feb17d";

Are you sure the version doesn't break version sorting? 

I would like to see a version like 20170217_d (for the exact format, grep the repository to see other examples with dates in the version), if this assumption is invalid.
