From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Fix gi-glib, gi-cairo and gi-xlib for 8.2
Date: Mon, 17 Sep 2018 13:28:13 +0000
Message-ID: <46767.rc218067525@nixpkgs.nixlore.dev>
In-Reply-To: <46767.rc218066133@nixpkgs.nixlore.dev>
References: <46767@nixpkgs.nixlore.dev> <46767.rc218066133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46767#discussion_r218067525
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
> @@ -96,4 +96,9 @@ self: super: {
>      haddock-library = dontHaddock (dontCheck self.haddock-library_1_5_0_1);
>    }));
>  
> +  # ???

Ah yeah, I intentionally put it there because I don't know why that override is needed. Will update if I find out
