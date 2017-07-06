From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: init at jul17a
Date: Thu, 06 Jul 2017 07:47:21 +0000
Message-ID: <27138.rc125831351@nixpkgs.nixlore.dev>
In-Reply-To: <27138.rc125829296@nixpkgs.nixlore.dev>
References: <27138@nixpkgs.nixlore.dev> <27138.rc125829296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27138#discussion_r125831351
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

@bzizou In order to make your life (and that of everyone else) easier, you could e-mail the author of Gildas. Alternatively, you could parse the format they are using and compute the version based on their version. This way, if you ever automate the update process, there is no manual work required anymore.
