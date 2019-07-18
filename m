From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Thu, 18 Jul 2019 18:58:25 +0000
Message-ID: <65035.rc305068574@nixpkgs.nixlore.dev>
In-Reply-To: <65035.rc305056788@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev> <65035.rc305056788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#discussion_r305068574
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysparse/default.nix b/pkgs/development/python-modules/pysparse/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, numpy
> +, setuptools
> +, blas

This is so that in the future someone could provide mkl, atlas, blas instead. We do a similar thing with numpy
