From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.immutables, pythonPackages.contextvars
Date: Thu, 10 May 2018 17:24:40 +0000
Message-ID: <40189.rc187398965@nixpkgs.nixlore.dev>
In-Reply-To: <40189.patch.1bfa8c294c60@nixpkgs.nixlore.dev>
References: <40189@nixpkgs.nixlore.dev> <40189.patch.1bfa8c294c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40189#discussion_r187398965
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -533,6 +533,10 @@ in {
>  
>    asyncio = callPackage ../development/python-modules/asyncio {};
>  
> +  immutables = callPackage ../development/python-modules/immutables {};
> +
> +  contextvars = callPackage ../development/python-modules/contextvars {};

The attributes in this file should be ordered alphabetically
