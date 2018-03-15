From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Thu, 15 Mar 2018 09:34:22 +0000
Message-ID: <36902.rc174721998@nixpkgs.nixlore.dev>
In-Reply-To: <36902.rc174074573@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.rc174074573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r174721998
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

This is worth documenting in a comment and/or the commit message.
