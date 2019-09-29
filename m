From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.16.1 -> 0.19.0
Date: Sun, 29 Sep 2019 11:15:29 +0000
Message-ID: <66125.rc329349657@nixpkgs.nixlore.dev>
In-Reply-To: <66125.patch.2a7a9a395405@nixpkgs.nixlore.dev>
References: <66125@nixpkgs.nixlore.dev> <66125.patch.2a7a9a395405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66125#discussion_r329349657
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -26,14 +35,13 @@ let
>  in
>  
>  with py.pkgs;
> -
>  buildPythonApplication rec {
>    pname = "aws-sam-cli";
> -  version = "0.16.1";
> +  version = "0.19.0";

https://github.com/awslabs/aws-sam-cli/tree/v0.22.0

It's unfortunate this was open so long for the update to be out of date.
But a successful nudge helped with at least one thing :smile:
