From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install doesn't find ghc
Date: Wed, 11 Feb 2015 13:19:02 +0000
Message-ID: <6299.c73879289@nixpkgs.nixlore.dev>
In-Reply-To: <6299@nixpkgs.nixlore.dev>
References: <6299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6299#issuecomment-73879289
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why cabal-install should also bring `ghc` into the user environment. Parts of cabal-install work just fine without GHC, and you might not even need ghc to use cabal install (it also supports other compiler)
