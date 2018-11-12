From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] sphinx_1_2: use uppercase for override
Date: Mon, 12 Nov 2018 13:22:16 +0000
Message-ID: <50269.rc232654409@nixpkgs.nixlore.dev>
In-Reply-To: <50269.r173895602@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev> <50269.r173895602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269#discussion_r232654409
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3744,10 +3744,10 @@ in {
>    sphinx = callPackage ../development/python-modules/sphinx { };
>  
>    sphinx_1_2 = self.sphinx.overridePythonAttrs rec {
> -    name = "sphinx-1.2.3";
> +    name = "Sphinx-${version}";
>      version = "1.2.3";
>      src = pkgs.fetchurl {

`oldAttrs.src.override`
