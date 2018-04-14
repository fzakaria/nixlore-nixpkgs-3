From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Sat, 14 Apr 2018 17:52:38 +0000
Message-ID: <32416.rc181558987@nixpkgs.nixlore.dev>
In-Reply-To: <32416.r112214563@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.r112214563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r181558987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patsy/default.nix b/pkgs/development/python-modules/patsy/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "patsy";
> +  version = "0.4.1";
> +
> +  # Not available via pypi as of 2017-12-07
> +  src = fetchurl {

It seems it's now available on PyPI: https://pypi.org/project/patsy/
