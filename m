From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: init at 2018-07-01
Date: Sun, 01 Jul 2018 13:54:12 +0000
Message-ID: <42824.rc199350357@nixpkgs.nixlore.dev>
In-Reply-To: <42824.patch.de64c6f296ea@nixpkgs.nixlore.dev>
References: <42824@nixpkgs.nixlore.dev> <42824.patch.de64c6f296ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42824#discussion_r199350357
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, eigen3_3, zlib
> +, libpng, boost, qt5, guile
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "libfive-${version}";
> +  version = "755f7fed";

If the package doesn't have frequent releases, usually the date of the commit is used as the version then, in YYYY-MM-DD format.
