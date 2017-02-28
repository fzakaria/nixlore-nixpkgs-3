From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Tue, 28 Feb 2017 01:01:13 +0000
Message-ID: <20444.rc103353249@nixpkgs.nixlore.dev>
In-Reply-To: <20444.rc103110165@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev> <20444.rc103110165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#discussion_r103353249
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9761,6 +9761,10 @@ in
>  
>    leaps = callPackage ../development/tools/leaps { };
>  
> +  ### DEVELOPMENT / JAVA MODULES
> +
> +  javaPackages = recurseIntoAttrs (callPackage ./java-packages.nix { });

or merge it now as is, and then work on fixing it
