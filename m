From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.fltkhs
Date: Wed, 21 Nov 2018 15:04:23 +0000
Message-ID: <50828.c440695725@nixpkgs.nixlore.dev>
In-Reply-To: <50828@nixpkgs.nixlore.dev>
References: <50828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50828#issuecomment-440695725
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the addition of fltkhs 1.4.x in 0aff1d86800570799ac16912fc3cda9e177ebdb6. The necessary fixes in cabal2nix are in https://github.com/NixOS/cabal2nix/commit/210398918c9c82ea56db5c378fb7c5a318e36b59. The updated package set is in 59a8047dcb9916f342cc9c1146ef333d77316bd5. `fltkhs` should now compile fine in the `haskell-updates` branch. I'll merge to `master` soon!
