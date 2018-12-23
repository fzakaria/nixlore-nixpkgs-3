From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Sun, 23 Dec 2018 21:26:47 +0000
Message-ID: <52580.rc243776295@nixpkgs.nixlore.dev>
In-Reply-To: <52580.rc243742678@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.rc243742678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243776295
X-GitHub-Login: elohmeier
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

done
