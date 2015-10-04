From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Sun, 04 Oct 2015 14:58:15 +0000
Message-ID: <10215.c145356135@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-145356135
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah. In the short term, I believe there exists versions of ghcjs for only more recent LTSs.

In the long term, yes I suppose it will double the number of package sets. Is that a problem though? We don't need to cache every package set. And since the LTS has the same packages for GHC or GHCJS, it shouldn't actually require more cabal2nix scraping, just generating a `compiler -> package set` expression to be instantiated with the correct version of ghcjs and ghc.
