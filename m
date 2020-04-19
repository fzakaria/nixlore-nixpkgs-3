From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.17.0 -> 1.20.1
Date: Sun, 19 Apr 2020 15:30:08 +0000
Message-ID: <85488.rc410929578@nixpkgs.nixlore.dev>
In-Reply-To: <85488.rc410702462@nixpkgs.nixlore.dev>
References: <85488@nixpkgs.nixlore.dev> <85488.rc410702462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85488#discussion_r410929578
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

@ThomasMader If I need to override bootstrap ldc in an overlay, how do I do that?
