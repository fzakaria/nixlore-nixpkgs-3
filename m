From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4 package overrides
Date: Wed, 31 Jan 2018 17:28:19 +0000
Message-ID: <34404.rc165126774@nixpkgs.nixlore.dev>
In-Reply-To: <34404.rc165005384@nixpkgs.nixlore.dev>
References: <34404@nixpkgs.nixlore.dev> <34404.rc165005384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34404#discussion_r165126774
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -41,4 +41,1041 @@ self: super: {
> [...]
> +    ## Upstreamed, awaiting a Hackage release
> +    ##
> +    ##     • Could not deduce (Semigroup (IterT m a))
> +    ##         arising from the superclasses of an instance declaration
> +    ##       from the context: (Monad m, Monoid a)
> +    src = pkgs.fetchgit {
> +      url    = "https://github.com/ekmett/free";
> +      rev    = "fcefc71ed302f2eaf60f020046bad392338b3109";

My only concern them being such a mess, I'm somewhat ashamed to bring them to light -- this is truly a case of exploratory chaos -- in bash..

That said, I'll close my eyes and still do this -- just give me a bit more time..
