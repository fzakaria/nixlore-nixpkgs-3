From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Mon, 27 Aug 2018 05:55:18 +0000
Message-ID: <43865.rc212871863@nixpkgs.nixlore.dev>
In-Reply-To: <43865.rc212841215@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev> <43865.rc212841215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r212871863
X-GitHub-Login: basvandijk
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

Mmm maybe an alias might be in order here...
