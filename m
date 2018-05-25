From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyezminc: init at 1.2
Date: Fri, 25 May 2018 21:22:30 +0000
Message-ID: <41086.rc191012348@nixpkgs.nixlore.dev>
In-Reply-To: <41086.patch.a6a38c7118a3@nixpkgs.nixlore.dev>
References: <41086@nixpkgs.nixlore.dev> <41086.patch.a6a38c7118a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41086#discussion_r191012348
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyezminc/default.nix b/pkgs/development/python-modules/pyezminc/default.nix
> @@ -0,0 +1,36 @@
> +{ buildPythonPackage, isPy3k, fetchFromGitHub, stdenv,
> +  netcdf, hdf5, libminc, ezminc,
> +  cython, numpy, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyezminc";
> +  version = "1.2";

`1.2.01`
