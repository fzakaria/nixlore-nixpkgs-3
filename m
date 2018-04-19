From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 19 Apr 2018 08:56:56 +0000
Message-ID: <32416.rc182677237@nixpkgs.nixlore.dev>
In-Reply-To: <32416.r112214563@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.r112214563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r182677237
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patsy/default.nix b/pkgs/development/python-modules/patsy/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    six
> +    numpy
> +    scipy
> +  ];
> +
> +  meta = {
> +    description = "A Python package for describing statistical models";
> +    homepage = "https://github.com/pydata/patsy";

no quotes
