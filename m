From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskell: get cabal-install 3.0.0.0 building on ghc-8.6.5 and ghc-8.8.1
Date: Wed, 28 Aug 2019 13:29:35 +0000
Message-ID: <67624.rc318580299@nixpkgs.nixlore.dev>
In-Reply-To: <67624.patch.f88e075bae43@nixpkgs.nixlore.dev>
References: <67624@nixpkgs.nixlore.dev> <67624.patch.f88e075bae43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67624#discussion_r318580299
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -85,18 +84,6 @@ self: super: {
>        sed -i -e 's/time < 1.9/time < 2/' tar.cabal
>      '';
>    });
> -  resolv = overrideCabal (overrideSrc super.resolv {

The latest version of resolv now builds with ghc-8.8.1.
