From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable library-for-ghci by default
Date: Fri, 12 Apr 2019 07:00:46 +0000
Message-ID: <59297.c482461768@nixpkgs.nixlore.dev>
In-Reply-To: <59297@nixpkgs.nixlore.dev>
References: <59297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59297#issuecomment-482461768
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti It looks like ghc822 and ghc864 have succeeded:

ghc822: https://hydra.nixos.org/build/92045197
ghc864: https://hydra.nixos.org/build/92047012

Hopefully we can get ghc844 (and, well, ghc865) succeeding soon too.

Although now that ghc864 has succeeded, hopefully a bunch of the Haskell packages will start succeeding now too.
