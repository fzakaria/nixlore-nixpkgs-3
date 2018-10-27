From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Sat, 27 Oct 2018 11:22:24 +0000
Message-ID: <45744.c433612177@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-433612177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=ef0387ab-ea2e-4eb1-8b50-b8194ea2e033)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/cdhk0cpvh82cmi20bzy1fj52lg9l2h11-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0lisr4jzafa632g3n1m07h3pqhq5066k-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qdng8r817a23ghgc4xp9kf6m428lkr6n-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/g7xpi6y5l59x5h2mdqq7qi48sks2pvzq-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/bv84xjcxf4ijlsmrikndqgg7l50i0qlv-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/2syhhva2zxf58zrc8qkcnaspfnxnb4ql-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ljm6qpifh6w5nrp87bqhjf7hrzzcjv4c-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/xff93yahgi1dgnra6dz2v30yays2ljk8-swift-corefoundation.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/hwhsr3mdyrccf6mbs5k7yd46z5bmya9p-stdenv-darwin.drv': 42 dependencies couldn't be built
error: build of '/nix/store/hwhsr3mdyrccf6mbs5k7yd46z5bmya9p-stdenv-darwin.drv' failed
```
