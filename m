From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHCJS darwin fixes
Date: Tue, 29 May 2018 20:47:02 +0000
Message-ID: <41120.c392938534@nixpkgs.nixlore.dev>
In-Reply-To: <41120@nixpkgs.nixlore.dev>
References: <41120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41120#issuecomment-392938534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41120&attempt_id=c98fadba-1946-4f4a-bd06-ae4dd4cbec82)

Attempted: haskell.compiler.ghcjs, haskell.compiler.ghcjs82, haskell.compiler.ghcjs84

Partial log (click to expand)
```
Installing library in /nix/store/c24dicxyyjxwnhvf9s7d1myk40rkxqy5-ghc-api-ghcjs-8.2.2/lib/ghc-8.2.2/ghc-api-ghcjs-8.2.2
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c24dicxyyjxwnhvf9s7d1myk40rkxqy5-ghc-api-ghcjs-8.2.2/lib
patching script interpreter paths in /nix/store/c24dicxyyjxwnhvf9s7d1myk40rkxqy5-ghc-api-ghcjs-8.2.2
building of '/nix/store/k0dfv0nhg30vam6gg68ch01slyxgv22i-ghc-api-ghcjs-8.2.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/vp8qwfh48vqc2vhl61v8h2cdjpdh7vkk-haddock-api-ghcjs-2.18.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x5smqiq4w3yh762ypmddz09h7xycnqmf-ghcjs-8.2.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pwb4bawf6vlf92dkvp4av0flmgcxpshj-ghcjs.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7pvq3r4sa9svc3md5i416mgnkw0lhmg1-ghcjs.drv', '/nix/store/pwb4bawf6vlf92dkvp4av0flmgcxpshj-ghcjs.drv' failed
```
