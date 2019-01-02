From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lambda-builders: init at 0.0.5
Date: Wed, 02 Jan 2019 07:23:48 +0000
Message-ID: <53097.rc244672201@nixpkgs.nixlore.dev>
In-Reply-To: <53097.patch.9cf54ae67089@nixpkgs.nixlore.dev>
References: <53097@nixpkgs.nixlore.dev> <53097.patch.9cf54ae67089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53097#discussion_r244672201
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-lambda-builders/default.nix b/pkgs/development/python-modules/aws-lambda-builders/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python library to compile, build & package AWS Lambda functions for several runtimes & frameworks.";
> +    homepage = https://github.com/awslabs/aws-lambda-builders;
> +    license = lib.licenses.asl20;
> +    maintainers = with maintainers; [ jnsaff ];
> +  };
> +}

Missing final newline.
