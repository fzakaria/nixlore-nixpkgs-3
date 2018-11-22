From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport #50879
Date: Thu, 22 Nov 2018 15:16:41 +0000
Message-ID: <50880.c441059853@nixpkgs.nixlore.dev>
In-Reply-To: <50880@nixpkgs.nixlore.dev>
References: <50880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50880#issuecomment-441059853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50880&attempt_id=b9e90979-fbc0-461c-bb3a-852b70d92e97)

Attempted: haskell.compiler.ghcjs84

Partial log (click to expand)
```
                                 ^
   |
39 |     return stable_ptr_table[(StgWord)sp].addr;
   |                             ^
[324 of 515] Compiling CoreOpt          ( compiler/coreSyn/CoreOpt.hs, dist/build/CoreOpt.p_o )
building of '/nix/store/1xyd6kddkra86mgq18aq6lqlfxq74r04-ghc-api-ghcjs-8.4.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/z3jix4v11aligclm96yyqa9mj8amkfnp-haddock-api-ghcjs-2.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9z8hzg31cafxczl9z8109m3vwq9vva1f-ghcjs-8.4.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kvkmsan09zvdyfbianp2pqwyllqfxv77-ghcjs-8.4.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kvkmsan09zvdyfbianp2pqwyllqfxv77-ghcjs-8.4.0.1.drv' failed
```
