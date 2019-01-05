From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minc2-simple: init at 2018-12-20
Date: Sat, 05 Jan 2019 18:36:58 +0000
Message-ID: <51094.rc245484958@nixpkgs.nixlore.dev>
In-Reply-To: <51094.rc245475949@nixpkgs.nixlore.dev>
References: <51094@nixpkgs.nixlore.dev> <51094.rc245475949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51094#discussion_r245484958
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libminc/default.nix b/pkgs/development/libraries/libminc/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ zlib netcdf nifticlib hdf5 ];
> +  propagatedBuildInputs = [ zlib netcdf nifticlib hdf5 ];

All propagatedBuildInputs removed.
