From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal haddock 'cannot satisfy -package-id'
Date: Mon, 16 Jun 2014 13:45:42 +0000
Message-ID: <2468.c46179618@nixpkgs.nixlore.dev>
In-Reply-To: <2468@nixpkgs.nixlore.dev>
References: <2468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2468#issuecomment-46179618
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe ghc-wrapper is quite insufficient for daily use. Most Nix-based Haskell hackers seem to prefer the `ghcWithPackages` function to generate custom Haskell environments that are integrated more tightly and interact correctly with Cabal and friends. See https://nixos.org/wiki/Haskell#Customized_GHC_environment for further details.
