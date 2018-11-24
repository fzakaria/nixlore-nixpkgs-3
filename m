From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 04:17:24 +0000
Message-ID: <50951.rc236031890@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.39d1108b8066@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.39d1108b8066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236031890
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pytest, filelock, mock, pep8,
> +  cython,
> +  six, pyshp, shapely, geos, proj, numpy,
> +  gdal, pillow, matplotlib, pyepsg, pykdtree, scipy, owslib, fiona
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Cartopy";

```suggestion
  pname = "cartopy";
```

See https://nixos.org/nixpkgs/manual/#sec-package-naming
