From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.0 -> 1.7.1
Date: Mon, 07 May 2018 05:07:41 +0000
Message-ID: <40060.c386958403@nixpkgs.nixlore.dev>
In-Reply-To: <40060@nixpkgs.nixlore.dev>
References: <40060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40060#issuecomment-386958403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40060&attempt_id=7e6ad271-0c47-4d65-81ca-02a0f5d8104b)

Attempted: unbound

Partial log (click to expand)
```
cannot build derivation '/nix/store/ankln6fxaxiw21ldmqbpxjhgk0dszgbz-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/p2zr63j3dxbl4vnxgd5byn965sqjaj7q-dns-root-data-2017-10-24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wx60nfcj8q8mb1dg4ayd2cxk04mq55q3-expat-2.2.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1859f9lw82qwfgsym7l03g6n8wj52mj3-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0b0cfprrmj7yyxfmwvg9gfq7zsz62d6p-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/z5v55l1zdwv939pzbna68z0mcjbd2fgw-nettle-3.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/297wqjlr1fysb2r3qkw565rx8g6agp2s-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/siz5rcyzj5dhrfy34fxanp9rca9wqagq-libevent-2.1.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/993sijbvy42nhsmyd967j5ma7s83fb4r-unbound-1.7.1.drv': 7 dependencies couldn't be built
error: build of '/nix/store/993sijbvy42nhsmyd967j5ma7s83fb4r-unbound-1.7.1.drv' failed
```
