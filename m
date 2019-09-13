From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.z3-solver: init at 4.8.5.0
Date: Fri, 13 Sep 2019 17:34:45 +0000
Message-ID: <68430.rc324293986@nixpkgs.nixlore.dev>
In-Reply-To: <68430.patch.e9c4c67f6138@nixpkgs.nixlore.dev>
References: <68430@nixpkgs.nixlore.dev> <68430.patch.e9c4c67f6138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68430#discussion_r324293986
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/z3-solver/default.nix b/pkgs/development/python-modules/z3-solver/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "z3-solver";
> +  version = "4.8.5.0";
> +
> +  src = fetchPypi {

please include a link to the actual source in the correct repo/branch. It seems quite hard to find it.
