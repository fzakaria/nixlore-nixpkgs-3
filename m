From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix build compiling with ghc 8.4.4
Date: Thu, 21 Feb 2019 07:35:23 +0000
Message-ID: <53748.rc258807458@nixpkgs.nixlore.dev>
In-Reply-To: <53748.r206156439@nixpkgs.nixlore.dev>
References: <53748@nixpkgs.nixlore.dev> <53748.r206156439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53748#discussion_r258807458
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
> @@ -45,7 +45,6 @@ self: super: {
>    unordered-containers = dontCheck super.unordered-containers;
>  
>    # Test suite does not compile.
> -  cereal = dontCheck super.cereal;

This change is unrelated to purescript. It would be better to submit it in a separate PR, because this change is totally uncontroversial and it can be merged very quickly.
