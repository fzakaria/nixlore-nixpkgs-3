From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hail: add patches to relax cabal dependencies
Date: Thu, 07 Nov 2019 20:46:54 +0000
Message-ID: <72923.rc343866117@nixpkgs.nixlore.dev>
In-Reply-To: <72923.patch.0b67141f746d@nixpkgs.nixlore.dev>
References: <72923@nixpkgs.nixlore.dev> <72923.patch.0b67141f746d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72923#discussion_r343866117
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -43,7 +43,7 @@ core-packages:
>    - ghcjs-base-0
>  
>  default-package-overrides:
> -  # LTS Haskell 14.12
> +  # LTS Haskell 14.13

You don't actually need to regenerate the `default-package-overrides` part of this file.

In general, @peti will do this once a week a or so.
