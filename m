From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Fri, 21 Dec 2018 18:06:10 +0000
Message-ID: <52580.rc243653027@nixpkgs.nixlore.dev>
In-Reply-To: <52580@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243653027
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "1s5b09qy8ijafd4c0hkchkf7jr268gq1s0mal9g3vbfx0shqk5kf";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ jsonschema pyyaml six ];
> +
> +  checkPhase = ''
> +    py.test

Same as https://github.com/NixOS/nixpkgs/pull/52580/files#r243652803
