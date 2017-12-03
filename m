From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.quandl: 3.0.0 -> 3.2.1
Date: Sun, 03 Dec 2017 21:27:01 +0000
Message-ID: <32202.rc154537275@nixpkgs.nixlore.dev>
In-Reply-To: <32202.rc154327630@nixpkgs.nixlore.dev>
References: <32202@nixpkgs.nixlore.dev> <32202.rc154327630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32202#discussion_r154537275
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -24454,6 +24406,15 @@ EOF
> [...]
> +
> +  jsondate = callPackage ../development/python-modules/jsondate { };
> +
> +  inflection = callPackage ../development/python-modules/inflection { };
> +
> +  quandl = callPackage ../development/python-modules/quandl { };
> +  # alias for an older package which did not support Python 3
> +  Quandl = callPackage ../development/python-modules/quandl { };

Done. Not all packages in `python-packages.nix` appear in alphabetical order so I thought it's not important.
