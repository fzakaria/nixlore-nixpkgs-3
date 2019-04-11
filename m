From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Thu, 11 Apr 2019 15:22:56 +0000
Message-ID: <59292.rc274480592@nixpkgs.nixlore.dev>
In-Reply-To: <59292.rc274328849@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.rc274328849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r274480592
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, postgresql, perl, cmake, gcc, boost, gmp, cgal, mpfr }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pgrouting";
> +  version = "2.6.2";
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ postgresql perl gcc boost gmp cgal mpfr ];

All true. Corrected.
