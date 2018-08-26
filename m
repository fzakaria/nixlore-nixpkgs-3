From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sun, 26 Aug 2018 22:41:16 +0000
Message-ID: <43865.rc212841215@nixpkgs.nixlore.dev>
In-Reply-To: <43865.patch.b64193f69bb1@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev> <43865.patch.b64193f69bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r212841215
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8423,7 +8425,7 @@ with pkgs;
>  
>    msitools = callPackage ../development/tools/misc/msitools { };
>  
> -  multi-ghc-travis = haskell.lib.justStaticExecutables haskellPackages.multi-ghc-travis;
> +  haskell-ci = haskell.lib.justStaticExecutables haskellPackages.haskell-ci;

@basvandijk Why this change?
