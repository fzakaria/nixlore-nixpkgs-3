From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmicrohttpd: 0.9.58 -> 0.9.59
Date: Tue, 27 Feb 2018 10:05:50 +0000
Message-ID: <35789.c368816923@nixpkgs.nixlore.dev>
In-Reply-To: <35789@nixpkgs.nixlore.dev>
References: <35789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35789#issuecomment-368816923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35789&attempt_id=6e492705-6c94-4ef1-b54c-89d745861927)

Partial log (click to expand)
```
cannot build derivation '/nix/store/4x31ps7cph0lgl26ha0vvdzlxbkq0fch-curl-7.58.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/d7k68422ld83bgxza6fv3fmvydr4ia46-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/bh99cw5sn213hxlpnxb20bx3xiixm1na-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6vsyvfg3kfhsr146rdyppljzrg0sq7fz-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/ki598si2afaxp2517ilisx6664l8d8fq-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/x8mfajzxq6n2hrba9irg4qjrcq0y01hf-libxml2-2.9.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/c9ak9497dw4gglarh0gj270qcvchzy1h-autogen-5.18.12.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/2mypr8k5mpzm2s9l34icx352liyrj5pf-gnutls-3.5.10.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/6miycgc620z2p19k2j2gyg8jdmm6clhg-libmicrohttpd-0.9.59.drv': 9 dependencies couldn't be built
error: build of '/nix/store/6miycgc620z2p19k2j2gyg8jdmm6clhg-libmicrohttpd-0.9.59.drv' failed
```
