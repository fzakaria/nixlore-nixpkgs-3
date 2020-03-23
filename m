From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Mon, 23 Mar 2020 01:48:52 +0000
Message-ID: <80355.c602320533@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-602320533
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this PR is updating `ghc822Binary`, while #83048 is doing the same for `ghc865Binary`. It looks like #83048 has already been merged into `haskell-updates`, but this PR still needs to be merged in.
> 
> @thefloweringash Is this correct?

Yep. I've been chasing the bootstrap compiler to bring ghc back to aarch64. On current `master` that's `ghc865Binary` which is now part of `haskell-updates` from #83048. For `release-20.03` it's `ghc822Binary` which is this PR. If this is merged, we should back port to 20.03.
