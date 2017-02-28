From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell ghc710x packages fixes
Date: Tue, 28 Feb 2017 15:15:21 +0000
Message-ID: <23252.rc103475428@nixpkgs.nixlore.dev>
In-Reply-To: <23252.rc103387007@nixpkgs.nixlore.dev>
References: <23252@nixpkgs.nixlore.dev> <23252.rc103387007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23252#discussion_r103475428
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
> @@ -182,6 +186,9 @@ self: super: {
>    # https://github.com/well-typed/hackage-security/issues/158
>    hackage-security = dontHaddock (dontCheck super.hackage-security);
>  
> +  # Fixed in 1.0.5, remove if stackage and configuration-hackage2nix.yaml catched up

That's reasonable, I'll update the PR accordingly.
