From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.1 -> 3.0.3
Date: Wed, 29 Jan 2020 15:20:48 +0000
Message-ID: <78774.rc372446652@nixpkgs.nixlore.dev>
In-Reply-To: <78774.rc372439423@nixpkgs.nixlore.dev>
References: <78774@nixpkgs.nixlore.dev> <78774.rc372439423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78774#discussion_r372446652
X-GitHub-Login: das-g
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

Oops, missed that. :see_no_evil:

Done in e8aa909. Also mentioned this in the issue description.
