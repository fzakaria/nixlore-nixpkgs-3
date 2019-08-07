From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylibgen: 2.0.1 -> 2.0.2
Date: Wed, 07 Aug 2019 14:47:52 +0000
Message-ID: <66242.rc311595929@nixpkgs.nixlore.dev>
In-Reply-To: <66242.rc311594777@nixpkgs.nixlore.dev>
References: <66242@nixpkgs.nixlore.dev> <66242.rc311594777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66242#discussion_r311595929
X-GitHub-Login: jonringer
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

there's a seperate pypi package with the same name. I was trying to go home and just wanted to push the progress. I guess i didn't have to open a pr... xD
