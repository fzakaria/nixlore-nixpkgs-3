From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hail: add patches to relax cabal dependencies
Date: Thu, 07 Nov 2019 20:52:20 +0000
Message-ID: <72923.rc343868400@nixpkgs.nixlore.dev>
In-Reply-To: <72923.rc343866353@nixpkgs.nixlore.dev>
References: <72923@nixpkgs.nixlore.dev> <72923.rc343866353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72923#discussion_r343868400
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -5353,7 +5263,6 @@ broken-packages:
>    - Haggressive
>    - hahp
>    - haiji
> -  - hail

Actually, no. I need to update the PR's target branch.
