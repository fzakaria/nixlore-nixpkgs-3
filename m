From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dependency-injector: init at 3.13.1
Date: Fri, 31 Aug 2018 15:18:10 +0000
Message-ID: <45871.rc214387946@nixpkgs.nixlore.dev>
In-Reply-To: <45871.patch.ba6b123adf49@nixpkgs.nixlore.dev>
References: <45871@nixpkgs.nixlore.dev> <45871.patch.ba6b123adf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45871#discussion_r214387946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -244,6 +244,8 @@ in {
>  
>    dendropy = callPackage ../development/python-modules/dendropy { };
>  
> +  dependency_injector = callPackage ../development/python-modules/dependency_injector { };

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines
