From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.16.1 -> 0.19.0
Date: Wed, 07 Aug 2019 16:32:18 +0000
Message-ID: <66125.rc311649500@nixpkgs.nixlore.dev>
In-Reply-To: <66125.rc311601905@nixpkgs.nixlore.dev>
References: <66125@nixpkgs.nixlore.dev> <66125.rc311601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66125#discussion_r311649500
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -647,7 +647,9 @@ in
>  
>    aws_shell = pythonPackages.callPackage ../tools/admin/aws_shell { };
>  
> -  aws-sam-cli = callPackage ../development/tools/aws-sam-cli { };
> +  aws-sam-cli = callPackage ../development/tools/aws-sam-cli {
> +    python = python3;

sure
