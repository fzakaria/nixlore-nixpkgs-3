From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse : init at unstable-2018-02-20
Date: Fri, 16 Feb 2018 19:09:05 +0000
Message-ID: <35042.c366330196@nixpkgs.nixlore.dev>
In-Reply-To: <35042@nixpkgs.nixlore.dev>
References: <35042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35042#issuecomment-366330196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35042&attempt_id=724516f9-fc98-4805-b1a1-57a3d90a16f8)

Partial log (click to expand)
```
copying path '/nix/store/lqkgypvv7xw3abfq0rkn284nrih6wy9w-libtool-2.4.6' from 'https://cache.nixos.org'...
100  1733    0  1733    0     0   3479      0 --:--:-- --:--:-- --:--:--  3472
copying path '/nix/store/6ppkgg9i0lrlbscmvxl3zg4y8xsjwdz4-util-linux-2.31.1-bin' from 'https://cache.nixos.org'...
output path '/nix/store/zn50c3xlqpyfhr6fbcnvxls0l3rdv0pc-0c44cb2abe402d6e352dd47ac8b7e7495c7c2a6f.patch' has sha256 hash '08p0gsm4xxsfwkf3rjd164mxdxz4kbf7lx4syh0plai5hzflzic6' when '0z53p7pi3ap05n0bxhmka4sz12cw2cjjvc7xn9jppbyynfzx32m0' was expected
100 57614  100 57614    0     0  45081      0  0:00:01  0:00:01 --:--:--  262k
unpacking source archive /build/371e4bee9caa254d842913df9bdbcc795c5b342c.tar.gz
copying path '/nix/store/2mhns0jya5rkq2ahnhpvjr7fxr52vbfg-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/cbshsxymwwwa3b55xwv8vivpx8wrxwlv-fuse-2.9.7' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/30hkzkj2xmhj8jk58dk24kf250hq270i-squashfuse-0.1.101-371e4be.drv': 1 dependencies couldn't be built
error: build of '/nix/store/30hkzkj2xmhj8jk58dk24kf250hq270i-squashfuse-0.1.101-371e4be.drv' failed
```
