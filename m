From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump GHCJS 8.4
Date: Thu, 22 Nov 2018 10:36:06 +0000
Message-ID: <50879.c440987374@nixpkgs.nixlore.dev>
In-Reply-To: <50879@nixpkgs.nixlore.dev>
References: <50879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50879#issuecomment-440987374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50879&attempt_id=8cc4346c-7f37-4e9a-b690-869b891b5fe9)

Attempted: haskell.compiler.ghcjs84

Partial log (click to expand)
```
cannot build derivation '/nix/store/j2pibcbj2g8zkphfsnh6bh91x3prkx1s-kan-extensions-5.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/a1rqz1cgh6x5crxvdpvsic0h0z196mf8-wai-extra-3.0.24.3.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/5f81rnc60ahzfy53xk55b5n311jw3n7f-lens-4.16.1.drv': 34 dependencies couldn't be built
cannot build derivation '/nix/store/9n8573hs0n3jq708f6pvgkrw7paqca00-warp-3.2.25.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/pdph7zapank91fxkgd9g3yl92wwkq8nw-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/jl7dk8hfn2i72wvjqd7r8g578wskxi2y-wai-app-static-3.1.6.2.drv': 22 dependencies couldn't be built
cannot build derivation '/nix/store/ksw2qp3h72icwvmqqc33gz4xphkrw5br-wai-websockets-3.0.1.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/nx57lzkbasrz3qdvnai09my61gbf3ri8-ghcjs-8.4.0.1.drv': 51 dependencies couldn't be built
cannot build derivation '/nix/store/far2hwlsk9bvylbhd79h3ndrfk0vnwjd-ghcjs-8.4.0.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/far2hwlsk9bvylbhd79h3ndrfk0vnwjd-ghcjs-8.4.0.1.drv' failed
```
