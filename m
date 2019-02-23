From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding xnd packages: libndtypes, ndtypes, libxnd, xnd, libgumath, gumath
Date: Sat, 23 Feb 2019 08:03:46 +0000
Message-ID: <51151.rc259570557@nixpkgs.nixlore.dev>
In-Reply-To: <51151.patch.eb36c3f28c26@nixpkgs.nixlore.dev>
References: <51151@nixpkgs.nixlore.dev> <51151.patch.eb36c3f28c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51151#discussion_r259570557
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgumath/default.nix b/pkgs/development/libraries/libgumath/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv
> +, fetchFromGitHub
> +, libndtypes
> +, libxnd
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "libgumath";

pname
