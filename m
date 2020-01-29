From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.1 -> 3.0.3
Date: Wed, 29 Jan 2020 15:09:38 +0000
Message-ID: <78774.rc372439423@nixpkgs.nixlore.dev>
In-Reply-To: <78774.patch.e8aa909fa753@nixpkgs.nixlore.dev>
References: <78774@nixpkgs.nixlore.dev> <78774.patch.e8aa909fa753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78774#discussion_r372439423
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -9,27 +9,17 @@ with stdenv.lib;
> [...]
> -    sha256 = "04rraqhygv8b8fy87qvdhkgx87whby9n98p3gxqr7kdrfymwnh8l";
> +    sha256 = "1rbyxmgmp27a5wvm4g70jr79bazhdl8q9rcch2b78m73njdv73xa";
>    };
>  
>    sourceRoot = "source/gdal";
>  
> -  patches = [
> -    ./001.3_0_1.darwin.patch

Please also remove this file.
