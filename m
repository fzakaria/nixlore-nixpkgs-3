From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcjs86: Bump ghc-8.6 branch, fix build.
Date: Thu, 19 Sep 2019 21:12:17 +0000
Message-ID: <68989.rc326385916@nixpkgs.nixlore.dev>
In-Reply-To: <68989.rc325955667@nixpkgs.nixlore.dev>
References: <68989@nixpkgs.nixlore.dev> <68989.rc325955667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68989#discussion_r326385916
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix b/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix
> @@ -1,7 +1,11 @@
> -{ haskellLib }:
> +{ haskellLib, happy_1_19_5 }:

I didn't get it from `self` because `common-overrides.nix` didn't use `self`.
