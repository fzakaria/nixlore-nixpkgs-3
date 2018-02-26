From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.02 -> 2.13.03
Date: Mon, 26 Feb 2018 21:17:32 +0000
Message-ID: <35675.c368653641@nixpkgs.nixlore.dev>
In-Reply-To: <35675@nixpkgs.nixlore.dev>
References: <35675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35675#issuecomment-368653641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35675&attempt_id=384e1f1b-ba41-4a9f-b750-9b9b1f10ba99)

Partial log (click to expand)
```
cannot build derivation '/nix/store/b7sjjmp9kszllsm7ycl289b9jzxifs74-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2gr8r2k08p1clq2y34cvf0gq5xfp95yd-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pdszj2hpvc3rsgjj9ibm737a651a2zdc-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zmh2w2a4vqy8mgrxhyjk37yd7cxs5469-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hsq8av1qb06s5rlqxb4gxb79rr9xrf2d-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bxjwdslmprzraicqxzlvkrmwrxhn0v4h-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/iay2cscrga843lqlck1hdhl4igphw42g-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/c64i9wy4j03bn5rgn1yz9q8ik599lq88-nasm-2.13.03.tar.bz2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rjhw15wgzb3ks1lzhj2k27cmj0l3zk5k-nasm-2.13.03.drv': 4 dependencies couldn't be built
error: build of '/nix/store/rjhw15wgzb3ks1lzhj2k27cmj0l3zk5k-nasm-2.13.03.drv' failed
```
