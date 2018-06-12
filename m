From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Tue, 12 Jun 2018 20:17:18 +0000
Message-ID: <41894.rc194874505@nixpkgs.nixlore.dev>
In-Reply-To: <41894.patch.58a4b6d84c12@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev> <41894.patch.58a4b6d84c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#discussion_r194874505
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -4,13 +4,13 @@
> [...]
>    pname = "netCDF4";
>    name = "${pname}-${version}";
> -  version = "1.3.1";
> +  version = "1.4.0";
>  
>    disabled = isPyPy;
>  
>    src = fetchurl {

fetchPypi
