From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 07 Dec 2017 16:51:28 +0000
Message-ID: <32416.rc155578125@nixpkgs.nixlore.dev>
In-Reply-To: <32416.r81919468@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.r81919468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r155578125
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patsy/default.nix b/pkgs/development/python-modules/patsy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "patsy";
> +  version = "0.4.1";
> +
> +  src = fetchurl {

why not from PyPI?
