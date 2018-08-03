From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Fri, 03 Aug 2018 19:17:20 +0000
Message-ID: <44083.c410350595@nixpkgs.nixlore.dev>
In-Reply-To: <44083@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#issuecomment-410350595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44083&attempt_id=8206daf1-6698-4fbb-86c2-f9ad942569ea)

Attempted: pkgsCross.raspberryPi.postgresql

The following builds were skipped because they don't evaluate on x86_64-darwin: retroactively...

Partial log (click to expand)
```
cannot build derivation '/nix/store/qzjamw6aqcwvkqhyhx7k1hy8z3nf1xv2-glibc-2.27-armv6l-unknown-linux-gnueabihf.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pyh6qfvvr1k8rk00c4bnjb05rmz55zk3-libossp-uuid-1.6.2-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h545x6lmpcsm7ck1a5hj73xyys4pdngx-ncurses-6.1-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0x87jzvg1md8frwnw057rp3py6x6imh9-openssl-1.0.2o-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mr1m8xib82kn7j8wshmbfq5x6kl38srg-tzdata-2018e-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zx6hbxkdjd4386bvz39zllkn0ibpdbm4-zlib-1.2.11-armv6l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5phkdfxcganmkd7yjx3jn63vdh1kp3k8-libxml2-2.9.8-armv6l-unknown-linux-gnueabihf.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l3gf8scvvf1532yw66gxflzymn316p8v-readline-6.3p08-armv6l-unknown-linux-gnueabihf.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/23gxzs01jnrk7mihran0yma16x2g19x7-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf.drv': 9 dependencies couldn't be built
error: build of '/nix/store/23gxzs01jnrk7mihran0yma16x2g19x7-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf.drv' failed
```
