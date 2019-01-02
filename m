From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lambda-builders: init at 0.0.5
Date: Wed, 02 Jan 2019 07:23:27 +0000
Message-ID: <53097.rc244672173@nixpkgs.nixlore.dev>
In-Reply-To: <53097.patch.9cf54ae67089@nixpkgs.nixlore.dev>
References: <53097@nixpkgs.nixlore.dev> <53097.patch.9cf54ae67089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53097#discussion_r244672173
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-lambda-builders/default.nix b/pkgs/development/python-modules/aws-lambda-builders/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "aws_lambda_builders";
> +    sha256 = "4380dd8430f443b46867ff2b03c9673ed6042a3ffc6f05c18764d062d04c4049";
> +  };
> +
> +  doCheck = false;

Why are tests disabled?
