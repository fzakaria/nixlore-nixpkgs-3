From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 14:22:25 +0000
Message-ID: <37869.c376183263@nixpkgs.nixlore.dev>
In-Reply-To: <37869@nixpkgs.nixlore.dev>
References: <37869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37869#issuecomment-376183263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37869&attempt_id=0505d3a2-5d3e-4fcc-a0c9-4d6f7c9c0e46)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compilers.ghc822, haskell.compilers.ghc841

Partial log (click to expand)
```
Cannot nix-instantiate `haskell.compilers.ghc822' because:
[31;1merror:[0m attribute 'compilers' in selection path 'haskell.compilers.ghc822' not found

Cannot nix-instantiate `haskell.compilers.ghc841' because:
[31;1merror:[0m attribute 'compilers' in selection path 'haskell.compilers.ghc841' not found

```
