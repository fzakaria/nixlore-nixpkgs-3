From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove `pythonPackages.flask_cache`
Date: Wed, 18 Jul 2018 21:46:12 +0000
Message-ID: <43693.rc203540353@nixpkgs.nixlore.dev>
In-Reply-To: <43693.patch.1e454c5045b3@nixpkgs.nixlore.dev>
References: <43693@nixpkgs.nixlore.dev> <43693.patch.1e454c5045b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43693#discussion_r203540353
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-api/default.nix b/pkgs/development/python-modules/graphite-api/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "brutasse";
> +    repo = "graphite-api";
> +    rev = version;
> +    sha256 = "0sz3kav2024ms2z4q03pigcf080gsr5v774z9bp3zw29k2p47ass";
> +  };
> +
> +  patches = [ ./flask-caching-rebased.patch ];

Please add a link to https://github.com/brutasse/graphite-api/pull/239.
