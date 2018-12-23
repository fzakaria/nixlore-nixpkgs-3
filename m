From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Sun, 23 Dec 2018 21:26:38 +0000
Message-ID: <52580.rc243776290@nixpkgs.nixlore.dev>
In-Reply-To: <52580.rc243742620@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.rc243742620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243776290
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swagger-ui-bundle/default.nix b/pkgs/development/python-modules/swagger-ui-bundle/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "swagger_ui_bundle";
> +    inherit version;
> +    sha256 = "0kk6y8p1fhmnjnxfafdw6dm1xc5wj8101y5h7hcy3rb2bxc1i94q";
> +  };
> +
> +  propagatedBuildInputs = [ jinja2 flake8 ];

done
