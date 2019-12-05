From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Thu, 05 Dec 2019 01:23:22 +0000
Message-ID: <74091.rc354069819@nixpkgs.nixlore.dev>
In-Reply-To: <74091.rc353993328@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.rc353993328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r354069819
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-cli/default.nix b/pkgs/development/python-modules/databricks-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = "pytest tests";
> +  # tests folder is missing in PyPI

do you have an example of how you would like to use mlflow? probably help me gauge what would be reflected in the expressions
