From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Wed, 23 Jan 2019 09:57:47 +0000
Message-ID: <53433.c456740122@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-456740122
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an easy way to selectively build with older versions of GHC, Cabal etc? 

Build `haskell.packages.ghc844.darcs` to choose GHC 8.4.4, for example. The default name `darcs` is essentially an alias for `haskell.packages.ghc863.darcs`.
