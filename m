From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHCJS darwin fixes
Date: Mon, 28 May 2018 19:06:07 +0000
Message-ID: <41120.c392588208@nixpkgs.nixlore.dev>
In-Reply-To: <41120@nixpkgs.nixlore.dev>
References: <41120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41120#issuecomment-392588208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41120&attempt_id=96481244-ed7e-442a-9702-d9d4baf57ef7)

Attempted: haskell.compiler.ghcjs, haskell.compiler.ghcjs82, haskell.compiler.ghcjs84

Partial log (click to expand)
```
cannot build derivation '/nix/store/v3pmv1aaamav4j5k2n34mfrb3xgd0cp8-kan-extensions-5.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/p4qb7rxq26vxl97ai6ayvmfnlx4jvrvp-wai-extra-3.0.22.0.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/vm4ia7dpxr126ym55biai92lphfzkkl5-warp-3.2.22.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/i3ndj95p89i1nc36a5mn7mvzas4pnf7x-lens-4.16.1.drv': 34 dependencies couldn't be built
cannot build derivation '/nix/store/bf1zizaqq491kggclfvicvahcbkmakvx-wai-app-static-3.1.6.2.drv': 22 dependencies couldn't be built
cannot build derivation '/nix/store/wx1abkhs17xd9bqi8cajghq55nyv1pyx-yaml-0.8.30.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/qhl5nn2xd8kdla1kw1wiflcn7bkdcd4q-wai-websockets-3.0.1.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/8d1z4zrfsh4l7llkavdwk3irp7f7ak36-ghcjs-8.4.0.1.drv': 51 dependencies couldn't be built
cannot build derivation '/nix/store/w9yw7q9br4bng7jxxz59615jl8lj84ln-ghcjs.drv': 4 dependencies couldn't be built
error: build of '/nix/store/638wgmwbzp0p18xpllzwmih9z80g3pfh-ghcjs.drv', '/nix/store/w9yw7q9br4bng7jxxz59615jl8lj84ln-ghcjs.drv' failed
```
