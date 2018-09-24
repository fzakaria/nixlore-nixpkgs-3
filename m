From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable debug info
Date: Mon, 24 Sep 2018 15:25:44 +0000
Message-ID: <47251.c424015802@nixpkgs.nixlore.dev>
In-Reply-To: <47251@nixpkgs.nixlore.dev>
References: <47251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47251#issuecomment-424015802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47251&attempt_id=7ae40bc7-733f-454f-9cc6-d49e34cbe844)

Attempted: valgrind

Partial log (click to expand)
```
cannot build derivation '/nix/store/wb4wc70fal9vlkahyvzbnf5bgi2i9q3j-gmp-6.1.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xivgfrssf6596cw03kihjk9a15anzaji-ncurses-6.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/r0m1lbl2igifcgf88w0rn8fxj61cj7ac-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0b3gjwa2kr6ihp0accwhgdpi2dxsrg8j-texinfo-6.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/57532qrb02ywdavxmrp6nd68ncgi99w1-mpfr-4.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/p7lsi09fygn4wj1ghk05giz9dma02ihx-readline-6.3p08.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/j3n90cpjmixbm37ig858dgr7pzsg4cqn-python-2.7.15.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/j22nnfwnqam5fgmg7f2hrvlz25nxg2x2-gdb-8.1.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/ya2b33xmcxljiqxm6r3bas41lny42vql-valgrind-3.13.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/ya2b33xmcxljiqxm6r3bas41lny42vql-valgrind-3.13.0.drv' failed
```
