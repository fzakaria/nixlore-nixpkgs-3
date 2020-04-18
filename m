From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: compile with ghc 8.8
Date: Sat, 18 Apr 2020 01:53:58 +0000
Message-ID: <84573.rc410549457@nixpkgs.nixlore.dev>
In-Reply-To: <84573.patch.03891261d49d@nixpkgs.nixlore.dev>
References: <84573@nixpkgs.nixlore.dev> <84573.patch.03891261d49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84573#discussion_r410549457
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -45,6 +45,13 @@ self: super: {
>    # Needs older QuickCheck version
>    attoparsec-varword = dontCheck super.attoparsec-varword;
>  
> +  # http://bugs.darcs.net/issue2642

Thanks for submitting this upstream.  It looks like the author replied.

Maybe you should link the author to the patch from @nh2?  It might be useful to the author as a starting point to start updating darcs in a backward-compatible way.
