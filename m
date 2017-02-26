From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Sun, 26 Feb 2017 17:24:51 +0000
Message-ID: <20444.rc103110661@nixpkgs.nixlore.dev>
In-Reply-To: <20444.rc103110165@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev> <20444.rc103110165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#discussion_r103110661
X-GitHub-Login: copumpkin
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

Hmm, I don't see the lists you're speaking of. Can you point them out? It looks like `java-pacakges.nix` results in a big attrset full of attributes it inherits from other .nix files?
