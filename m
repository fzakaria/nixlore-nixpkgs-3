From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.8.3 -> 1.8.4, drop included patch \o/
Date: Sun, 28 Oct 2018 00:49:53 +0000
Message-ID: <49177.c433667232@nixpkgs.nixlore.dev>
In-Reply-To: <49177@nixpkgs.nixlore.dev>
References: <49177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49177#issuecomment-433667232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49177&attempt_id=b40d12fc-9566-4ae1-8fb0-4266ef15cb20)

Attempted: libgcrypt

Partial log (click to expand)
```
cannot build derivation '/nix/store/wbp29k76zk6cj7vq0yyg3s5rnvnylnp3-cctools-binutils-darwin-wrapper.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/6qsq5f2pnxs9jhqpcwzviwi1sz2d41lc-clang-wrapper-5.0.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/c4x9sql8bm8znr08vl3ssjw240gp5dmx-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/15cmf158q2d2m8kchm4c7hsr9d04ly4d-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/n3l61aqhxyhjr3xkisx5vvi545vzcqp8-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/i582qicviz5vdixpf542jgvi9gvc5d91-stdenv-darwin.drv': 41 dependencies couldn't be built
cannot build derivation '/nix/store/gfc41iwvfzfa4j0xa88h5j1dg8nwrzs2-gettext-0.19.8.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/h3k17fjpr3j0zisbqwh9d47r311l3ldg-libgpg-error-1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ilicrzqxlwrgbz84139l1bvn1z6aw5db-libgcrypt-1.8.4.drv': 5 dependencies couldn't be built
error: build of '/nix/store/ilicrzqxlwrgbz84139l1bvn1z6aw5db-libgcrypt-1.8.4.drv' failed
```
