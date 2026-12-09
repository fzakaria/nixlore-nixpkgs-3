From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc1001: init at 10.0.1alpha2
Date: Wed, 09 Dec 2026 05:54:46 +0000
Message-ID: <589534.rc4852218757@nixpkgs.nixlore.dev>
In-Reply-To: <589534.patch.c4eb52ccc114@nixpkgs.nixlore.dev>
References: <589534@nixpkgs.nixlore.dev> <589534.patch.c4eb52ccc114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589534#discussion_r4852218757
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209055446.OR1V5UPqaZB1a8uStdRysIzvgENNBgzacMvOQgGih4Q@z>

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-10.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-10.0.x.nix
> @@ -0,0 +1,247 @@
> +{ pkgs, haskellLib }:
> +

I think this file should probably be more minimal for starters
