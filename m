From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcml: init -> 0.9.5
Date: Mon, 01 May 2017 16:05:38 +0000
Message-ID: <25395.rc114146688@nixpkgs.nixlore.dev>
In-Reply-To: <25395.patch.9379fd54f78c@nixpkgs.nixlore.dev>
References: <25395@nixpkgs.nixlore.dev> <25395.patch.9379fd54f78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25395#discussion_r114146688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/srcml/default.nix b/pkgs/applications/version-management/srcml/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, cmake, libxml2, libxslt, boost, libarchive, python, antlr }:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  pname = "srcml";

`pname` does not serve a purpose here.
