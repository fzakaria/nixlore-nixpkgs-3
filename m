From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 04:19:51 +0000
Message-ID: <50951.rc236031917@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.46aedcafb39d@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.46aedcafb39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236031917
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -0,0 +1,25 @@
> +{ buildPythonPackage, lib, fetchPypi,
> +    numpy, affine, cligj, click-plugins, snuggs, gdal

```suggestion
  numpy, affine, cligj, click-plugins, snuggs, gdal
```
