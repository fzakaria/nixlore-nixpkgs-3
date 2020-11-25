From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wsnsimpy: init at 0.2.5
Date: Wed, 25 Nov 2020 02:17:27 +0000
Message-ID: <75378.rc530064172@nixpkgs.nixlore.dev>
In-Reply-To: <75378.patch.a4ad81771019@nixpkgs.nixlore.dev>
References: <75378@nixpkgs.nixlore.dev> <75378.patch.a4ad81771019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75378#discussion_r530064172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsnsimpy/default.nix b/pkgs/development/python-modules/wsnsimpy/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +# GUI-based visualization of the simulation is optional
> +, enableVisualization ? true }:
> +
> +buildPythonPackage rec {
> +  pname = "wsnsimpy";
> +  version = "0.2.5";
> +
> +  # According to PyPI, this library is for Python 3+.

```suggestion

```
We trust pypi on this info.
