From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 14:23:14 +0000
Message-ID: <37869.c376183548@nixpkgs.nixlore.dev>
In-Reply-To: <37869@nixpkgs.nixlore.dev>
References: <37869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37869#issuecomment-376183548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37869&attempt_id=59e698d5-ab92-498e-811b-b2a3df207869)

The following builds were skipped because they don't evaluate on x86_64-darwin: haskell.compilers.ghc822, haskell.compilers.ghc841

Partial log (click to expand)
```
Cannot nix-instantiate `haskell.compilers.ghc822' because:
[31;1merror:[0m attribute 'compilers' in selection path 'haskell.compilers.ghc822' not found

Cannot nix-instantiate `haskell.compilers.ghc841' because:
[31;1merror:[0m attribute 'compilers' in selection path 'haskell.compilers.ghc841' not found

```
