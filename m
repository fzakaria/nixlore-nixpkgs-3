From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 8.4/8.2 in sandboxed builds
Date: Sun, 03 Jun 2018 21:16:49 +0000
Message-ID: <41411.c394192070@nixpkgs.nixlore.dev>
In-Reply-To: <41411@nixpkgs.nixlore.dev>
References: <41411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41411#issuecomment-394192070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41411&attempt_id=bafb902e-5842-4726-8bd1-0f9e1655edfc)

Attempted: haskell.compiler.ghcjs

Partial log (click to expand)
```
   ghc             -         /nix/store/6qd7z9w1hi1885almynw4088n8v0xii9-ghc-8.2.2/bin/ghc
   ghc-pkg         -         /nix/store/6qd7z9w1hi1885almynw4088n8v0xii9-ghc-8.2.2/bin/ghc-pkg
   cabal           2.2.0.0   /nix/store/vpx09z06x7v03kv0xn0h8si08655zi8s-cabal-install-2.2.0.0/bin/cabal
   node            v8.11.2   /nix/store/r5bjzib4gwnkpi4a2cr4r54imznwvxrq-nodejs-8.11.2/bin/node
   haddock-ghcjs   -         /nix/store/ln9cv6ahnxgsx9fwvmi35c6cdawk1fzk-ghcjs-8.2.0.1/bin/haddock-ghcjs
   npm             -         /nix/store/r5bjzib4gwnkpi4a2cr4r54imznwvxrq-nodejs-8.11.2/bin/npm


/build/configured-ghcjs-src/lib/boot$ writing /nix/store/ln9cv6ahnxgsx9fwvmi35c6cdawk1fzk-ghcjs-8.2.0.1/libexec/ghcjs_boot.completed
/nix/store/ln9cv6ahnxgsx9fwvmi35c6cdawk1fzk-ghcjs-8.2.0.1
```
