From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyezminc: init at 1.2
Date: Fri, 25 May 2018 22:12:03 +0000
Message-ID: <41086.rc191019853@nixpkgs.nixlore.dev>
In-Reply-To: <41086.rc191012031@nixpkgs.nixlore.dev>
References: <41086@nixpkgs.nixlore.dev> <41086.rc191012031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41086#discussion_r191019853
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyezminc/default.nix b/pkgs/development/python-modules/pyezminc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  netcdf, hdf5, libminc, ezminc,
> +  cython, numpy, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyezminc";
> +  version = "1.2";
> +  name = "${pname}-${version}";

`name` is set automatically by `buildPythonPackage`
