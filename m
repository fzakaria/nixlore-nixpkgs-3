From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Fri, 21 Dec 2018 18:06:22 +0000
Message-ID: <52580.rc243653066@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.6270f3955e0c@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.6270f3955e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243653066
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swagger-ui-bundle/default.nix b/pkgs/development/python-modules/swagger-ui-bundle/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v0.0.2";
> +    sha256 = "1nss4qf5842x839f7acm1vi6wz4jnv60g8zssdbx3mhrq47bcjlm";
> +  };
> +
> +  propagatedBuildInputs = [ jinja2 flake8 ];
> +
> +  # package contains no tests
> +  doCheck = false;

:+1:
