From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastavro: init at 0.22.9
Date: Wed, 22 Jan 2020 08:09:09 +0000
Message-ID: <78249.rc369415581@nixpkgs.nixlore.dev>
In-Reply-To: <78249.patch.a4058ef2666b@nixpkgs.nixlore.dev>
References: <78249@nixpkgs.nixlore.dev> <78249.patch.a4058ef2666b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78249#discussion_r369415581
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cython,
> +  flake8,
> +  numpy,
> +  pytest,
> +  pytestcov,
> +  twine,
> +  wheel,
> +}:

please use 
```

{ lib
, buildPythonPackage
, fetchPypi
, check-manifest
...
```
format
