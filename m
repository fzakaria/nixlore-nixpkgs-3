From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 14:22:36 +0000
Message-ID: <37867.c376183343@nixpkgs.nixlore.dev>
In-Reply-To: <37867@nixpkgs.nixlore.dev>
References: <37867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37867#issuecomment-376183343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37867&attempt_id=ea72500e-9b88-47f8-85e8-0889b2e56c0c)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compilers.ghc822, haskell.compilers.ghc841

Partial log (click to expand)
```
Cannot nix-instantiate `haskell.compilers.ghc822' because:
[31;1merror:[0m attribute 'compilers' in selection path 'haskell.compilers.ghc822' not found

Cannot nix-instantiate `haskell.compilers.ghc841' because:
[31;1merror:[0m attribute 'compilers' in selection path 'haskell.compilers.ghc841' not found

```
