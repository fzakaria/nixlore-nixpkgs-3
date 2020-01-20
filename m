From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] llvm: remove 3.5, 3.8 and 4
Date: Mon, 20 Jan 2020 11:36:41 +0000
Message-ID: <77989.rc368502346@nixpkgs.nixlore.dev>
In-Reply-To: <77989.rc368281910@nixpkgs.nixlore.dev>
References: <77989@nixpkgs.nixlore.dev> <77989.rc368281910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77989#discussion_r368502346
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
> @@ -5,7 +5,7 @@ with haskellLib;
>  self: super: {
>  
>    # Suitable LLVM version.
> -  llvmPackages = pkgs.llvmPackages_39;
> +  llvmPackages = pkgs.llvmPackages;

thx for reviewing, I will leave it then as is.
