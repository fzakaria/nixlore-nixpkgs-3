From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Wed, 14 Mar 2018 19:22:19 +0000
Message-ID: <36902.rc174582164@nixpkgs.nixlore.dev>
In-Reply-To: <36902.rc174074573@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.rc174074573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r174582164
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
>      wrapPythonPrograms
>    '';
>  
> -  enableParallelBuilding = true;
> +  enableParallelBuilding = false;

There were files missing in the installation before I set it to `false`.
