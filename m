From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Wed, 09 Jan 2019 13:28:00 +0000
Message-ID: <53599.rc246380669@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.53b996a62a4d@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.53b996a62a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r246380669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pyrsistent
> +    pyparsing
> +    cachecontrol
> +    pkginfo
> +    html5lib
> +    shellingham
> +    tomlkit
> +  ] ++ lib.optionals (isPy27 || isPy34) [ typing pathlib2 ]

Python 3.4 is no longer avaliable in Nixpkgs.
@FRidh I wonder why `isPy34` has not yet been removed.
