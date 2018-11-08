From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] client-ip-echo: 0.1.0.1 -> 0.1.0.3
Date: Thu, 08 Nov 2018 13:04:33 +0000
Message-ID: <49893.c436986913@nixpkgs.nixlore.dev>
In-Reply-To: <49893@nixpkgs.nixlore.dev>
References: <49893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49893#issuecomment-436986913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49893&attempt_id=29842147-70dc-4dc2-ba80-5311a89789af)

Attempted: client-ip-echo

Partial log (click to expand)
```

Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug

make[1]: *** [rts/ghc.mk:295: rts/dist/build/HeapStackCheck.o] Error 1
make: *** [Makefile:127: all] Error 2
builder for '/nix/store/q8naayl1j87njk2cj4ylrn8pxq13jxrn-ghc-8.4.4.drv' failed with exit code 2
cannot build derivation '/nix/store/ljgd1vvgcg6hfg6ln9vl8yla229xfcsg-hscolour-1.24.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bna6bcngz42z3zyr9dvpv3h78virrraf-network-2.6.3.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hk4449y51kw0d0vwdycscwd0vklzya3m-client-ip-echo-0.1.0.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/hk4449y51kw0d0vwdycscwd0vklzya3m-client-ip-echo-0.1.0.3.drv' failed
```
