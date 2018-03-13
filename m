From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 13 Mar 2018 10:10:43 +0000
Message-ID: <36902.rc174074573@nixpkgs.nixlore.dev>
In-Reply-To: <36902@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r174074573
X-GitHub-Login: lheckemann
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

Why?
