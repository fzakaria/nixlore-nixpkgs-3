From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aws-lambda-builders: init at 0.2.1
Date: Sun, 07 Apr 2019 04:16:36 +0000
Message-ID: <59089.rc272817071@nixpkgs.nixlore.dev>
In-Reply-To: <59089.patch.6663765dbbdb@nixpkgs.nixlore.dev>
References: <59089@nixpkgs.nixlore.dev> <59089.patch.6663765dbbdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59089#discussion_r272817071
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-lambda-builders/default.nix b/pkgs/development/python-modules/aws-lambda-builders/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    six
> +  ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/awslabs/aws-serverlessrepo-python;
> +    description = "A tool to compile, build and package AWS Lambda functions.";

```suggestion
    description = "A tool to compile, build and package AWS Lambda functions";
```
