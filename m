From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 20:51:15 +0000
Message-ID: <46453.rc218222951@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218220932@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218220932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218222951
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -214,276 +210,275 @@ let
>      fi
>    '';
>  
> -in
> -
> -assert allPkgconfigDepends != [] -> pkgconfig != null;
> -
> -stdenv.mkDerivation ({

You could add `-w` to `git diff` or `git blame` :)

I guess the github blame's won't work with this though. I could of course just not indent it, but then it's kinda ugly
