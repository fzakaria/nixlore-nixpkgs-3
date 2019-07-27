From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update ipython-kernel, ghc-parser, ihaskell to latest versions
Date: Sat, 27 Jul 2019 20:59:28 +0000
Message-ID: <60825.c515713237@nixpkgs.nixlore.dev>
In-Reply-To: <60825@nixpkgs.nixlore.dev>
References: <60825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60825#issuecomment-515713237
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news on this? Checking the last example from @peti, it seems like ghc-parser installs fine and likewise, is no longer marked as broken.  Came across ihaskell recently and I'd love to see it fixed on nixpkgs.

Edit: Looks like various ihaskell libraries (`ihaskell-blaze`, `ihaskell-charts`, etc) are ~broken~ do not build on GHC 8.6.5, as is mentioned [here](https://github.com/gibiansky/IHaskell#nix).
