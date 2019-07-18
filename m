From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Thu, 18 Jul 2019 18:59:17 +0000
Message-ID: <65035.rc305068951@nixpkgs.nixlore.dev>
In-Reply-To: <65035.rc305056788@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev> <65035.rc305056788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#discussion_r305068951
X-GitHub-Login: alexarice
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

fair enough
