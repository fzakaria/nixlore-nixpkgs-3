From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastavro: init at 0.22.9
Date: Wed, 22 Jan 2020 08:11:30 +0000
Message-ID: <78249.rc369416436@nixpkgs.nixlore.dev>
In-Reply-To: <78249.rc369415581@nixpkgs.nixlore.dev>
References: <78249@nixpkgs.nixlore.dev> <78249.rc369415581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78249#discussion_r369416436
X-GitHub-Login: arnoldfarkas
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

sure, will do it - and I also need to fix the maintainer attribute
