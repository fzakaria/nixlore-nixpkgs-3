From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: fix build and disable profiling by default
Date: Wed, 04 Sep 2019 20:07:21 +0000
Message-ID: <68009.rc320950632@nixpkgs.nixlore.dev>
In-Reply-To: <68009@nixpkgs.nixlore.dev>
References: <68009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68009#discussion_r320950632
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -105979,6 +105979,26 @@ self: {
>         hydraPlatforms = stdenv.lib.platforms.none;
>       }) {};
>  
> +  "happy_1_19_9" = callPackage

This file shouldn't be updated in PRs.  It is updated automatically:

https://github.com/NixOS/nixpkgs/pull/67438#issuecomment-525522019
