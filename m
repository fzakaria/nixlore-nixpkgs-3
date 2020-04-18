From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.17.0 -> 1.20.1
Date: Sat, 18 Apr 2020 18:07:19 +0000
Message-ID: <85488.rc410730666@nixpkgs.nixlore.dev>
In-Reply-To: <85488.rc410702462@nixpkgs.nixlore.dev>
References: <85488@nixpkgs.nixlore.dev> <85488.rc410702462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85488#discussion_r410730666
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4554,6 +4554,7 @@ in
>  
>    lalezar-fonts = callPackage ../data/fonts/lalezar-fonts { };
>  
> +  ldcBootstrap = callPackage ../development/compilers/ldc/bootstrap.nix { };

Could advertise it as `ldc_bin` or `ldc.bootstrap`, probably.

In any case, it should be exposed in some way, otherwise how one can override it.
