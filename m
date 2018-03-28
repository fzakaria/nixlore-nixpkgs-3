From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Wed, 28 Mar 2018 23:26:52 +0000
Message-ID: <38022.rc177918552@nixpkgs.nixlore.dev>
In-Reply-To: <38022.patch.f43d3bd9d67d@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.patch.f43d3bd9d67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r177918552
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10065,6 +10065,27 @@ in {
> [...]
> +    buildInputs = with self; [ dateutil pep8 pillow pyproj pytz pytest pytestcov requests tox ];
> +
> +    doCheck = false;
> +
> +    meta = {
> +      description = "Client programming with Open Geospatial Consortium (OGC) web service.";
> +      license = licenses.bsd3;
> +      homepage = "http://geopython.github.io/OWSLib/";

URLs do not need to be quoted.
