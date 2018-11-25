From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sun, 25 Nov 2018 19:44:13 +0000
Message-ID: <50951.rc236087053@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236040744@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236040744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236087053
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -0,0 +1,28 @@
> +{ buildPythonPackage, lib, fetchFromGitHub,
> +  cython,
> +  numpy, affine, attrs, cligj, click-plugins, snuggs, gdal,
> +  pytest, pytestcov, packaging, hypothesis, boto3
> +}:

@worldofpeace you marked this as resolved, but unless GitHub is being broken, it doesn't seem to have been fixed?
