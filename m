From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 12:12:26 +0000
Message-ID: <50951.rc236040744@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.46aedcafb39d@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.46aedcafb39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236040744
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

Commas should be at the start, not end, of lines. (See the [manual](https://nixos.org/nixpkgs/manual/#sec-syntax).)
