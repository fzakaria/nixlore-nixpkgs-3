From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Fri, 21 Dec 2018 18:06:57 +0000
Message-ID: <52580.rc243653192@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.6270f3955e0c@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.6270f3955e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243653192
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swagger-ui-bundle/default.nix b/pkgs/development/python-modules/swagger-ui-bundle/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  propagatedBuildInputs = [ jinja2 flake8 ];
> +
> +  # package contains no tests
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Swagger/OpenAPI First framework on top of Flask";
> +    homepage = https://github.com/zalando/connexion/;

I don't think this is the correct url.
