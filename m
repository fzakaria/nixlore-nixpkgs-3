From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylibgen: 2.0.1 -> 2.0.2
Date: Wed, 07 Aug 2019 14:45:54 +0000
Message-ID: <66242.rc311594777@nixpkgs.nixlore.dev>
In-Reply-To: <66242.patch.cbb40892ca8e@nixpkgs.nixlore.dev>
References: <66242@nixpkgs.nixlore.dev> <66242.patch.cbb40892ca8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66242#discussion_r311594777
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
> @@ -19,7 +21,7 @@ buildPythonPackage rec {
>  
>    checkInputs = [ pytest ];
>  
> -  # no tests in PyPI tarball
> +  # too lazy to add pre-commit package

what does this mean, we have `gitAndTools.pre-commit` maybe you can use `toPythonModule`?
