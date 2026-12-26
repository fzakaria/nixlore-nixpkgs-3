From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc912: fix cross build picking up target libffi
Date: Sat, 26 Dec 2026 21:59:03 +0000
Message-ID: <607766.rc5063006611@nixpkgs.nixlore.dev>
In-Reply-To: <607766.rc5062928052@nixpkgs.nixlore.dev>
References: <607766@nixpkgs.nixlore.dev> <607766.rc5062928052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607766#discussion_r5063006611
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -328,6 +328,24 @@
>          ./ghc-define-undefined-elf-st-visibility.patch
>        ]
>  
> +      # Fixes cross-compilation, 9.12 won't get this fix

> It doesn't apply, we'll have to fetch another patch for 9.10

No worries, I was more concerned about 9.14 - but if that is already in 9.14.2, no problem.
