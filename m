From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.16.1 -> 0.19.0
Date: Wed, 07 Aug 2019 14:53:19 +0000
Message-ID: <66125.rc311599091@nixpkgs.nixlore.dev>
In-Reply-To: <66125.patch.2a7a9a395405@nixpkgs.nixlore.dev>
References: <66125@nixpkgs.nixlore.dev> <66125.patch.2a7a9a395405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66125#discussion_r311599091
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -49,22 +57,25 @@ buildPythonApplication rec {
> [...]
>    meta = with lib; {
>      homepage = https://github.com/awslabs/aws-sam-cli;
>      description = "CLI tool for local development and testing of Serverless applications";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ andreabedini dhkl ];
> +
> +    longDescription = ''
> +      The AWS Serverless Application Model (SAM) is an open-source framework for building serverless applications. It provides shorthand syntax to express functions, APIs, databases, and event source mappings. With just a few lines of configuration, you can define the application you want and model it.

please use line breaks
