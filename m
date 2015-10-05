From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Mon, 05 Oct 2015 15:52:14 +0000
Message-ID: <10215.c145578013@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-145578013
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction from my previous comment: 

> whatever GHC compiler GHCJS expects (as of today, ghc7102)

Actually, for this particular case, it is not true that GHCJS expects a particular compiler (at least not today). In theory we could have, say, `haskell.packages.ghc7102_for_ghcjsHEAD` and `haskell.packages.ghc784_for_ghcjsHEAD`, but there is no need to add every possible combination of GHC version and GHCJS version right away; it can be done as the need for it arises.
