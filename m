From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs broken
Date: Fri, 22 Jul 2016 18:58:21 +0000
Message-ID: <17176.c234627473@nixpkgs.nixlore.dev>
In-Reply-To: <17176@nixpkgs.nixlore.dev>
References: <17176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17176#issuecomment-234627473
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression is that the package fails to build because the author of generic-deriving started naming one file `Pre4'9.hs` and the quote is possibly tripping up some tools down the line...

Is it possible to rename an issue? This issue is not ghcjs-specific, really it's about `haskell.packages.ghc7103.generic-deriving`.
