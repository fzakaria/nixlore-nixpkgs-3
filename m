From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 14:22:28 +0000
Message-ID: <37867.c376183283@nixpkgs.nixlore.dev>
In-Reply-To: <37867@nixpkgs.nixlore.dev>
References: <37867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37867#issuecomment-376183283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37867&attempt_id=3d57333b-88d2-41da-a70e-e5d7798a0e22)

The following builds were skipped because they don't evaluate on x86_64-linux: haskell.compilers.ghc822, haskell.compilers.ghc841

Partial log (click to expand)
```
Cannot nix-instantiate `haskell.compilers.ghc822' because:
[31;1merror:[0m attribute 'compilers' in selection path 'haskell.compilers.ghc822' not found

Cannot nix-instantiate `haskell.compilers.ghc841' because:
[31;1merror:[0m attribute 'compilers' in selection path 'haskell.compilers.ghc841' not found

```
