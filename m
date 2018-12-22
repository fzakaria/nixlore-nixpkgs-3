From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Sat, 22 Dec 2018 17:57:24 +0000
Message-ID: <52580.rc243742678@nixpkgs.nixlore.dev>
In-Reply-To: <52580@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243742678
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    pytest
> +  '';
> +
> +  # tests fail because of unresolvable network requests
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "OpenAPI Spec validator";

`description` should describe the software.
Maybe use https://github.com/p1c2u/openapi-spec-validator#about slightly.
Though it shouldn't be long or contain a line break.
