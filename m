From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 14:22:55 +0000
Message-ID: <37869.c376183448@nixpkgs.nixlore.dev>
In-Reply-To: <37869@nixpkgs.nixlore.dev>
References: <37869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37869#issuecomment-376183448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37869&attempt_id=d133071c-6a58-4edc-98c3-c9bc039cc992)

The following builds were skipped because they don't evaluate on x86_64-linux: haskell.compilers.ghc822, haskell.compilers.ghc841

Partial log (click to expand)
```
Cannot nix-instantiate `haskell.compilers.ghc822' because:
error: attribute 'compilers' in selection path 'haskell.compilers.ghc822' not found

Cannot nix-instantiate `haskell.compilers.ghc841' because:
error: attribute 'compilers' in selection path 'haskell.compilers.ghc841' not found

```
