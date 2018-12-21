From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Fri, 21 Dec 2018 18:06:01 +0000
Message-ID: <52580.rc243652996@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243652996
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "1psbql502xa7g8q4m7mpqpdicyb2kffgq9wvrq9jr7ld22k2m282";
> +  };
> +
> +  checkInputs = [ pytest mock flake8 ];
> +  propagatedBuildInputs = [ aiohttp aiohttp-jinja2 ujson gevent jsonschema clickclick pyyaml openapi-spec-validator inflection requests flask swagger-ui-bundle ];
> +
> +  checkPhase = ''
> +    py.test

Same as https://github.com/NixOS/nixpkgs/pull/52580/files#r243652803
