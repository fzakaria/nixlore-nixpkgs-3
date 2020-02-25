From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Tue, 25 Feb 2020 20:50:40 +0000
Message-ID: <80355.c591062413@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-591062413
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an unusual situation, in that `ghc822Binary` is only really there to bootstrap other GHC builds, but isn't it a bit odd to have a compiler package which can't compile anything on its own?

Is it even possible to make `hscolour` depend on `llvm` when built by `ghc822Binary` on aarch64?
