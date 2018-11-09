From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmicrohttpd: 0.9.59 -> 0.9.60
Date: Fri, 09 Nov 2018 20:51:38 +0000
Message-ID: <50066.c437491375@nixpkgs.nixlore.dev>
In-Reply-To: <50066@nixpkgs.nixlore.dev>
References: <50066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50066#issuecomment-437491375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50066&attempt_id=c197f506-3d7b-4f3e-93f0-097528bbed53)

Attempted: libmicrohttpd

Partial log (click to expand)
```
cannot build derivation '/nix/store/4h2d3nm1s05bx8xba783nqig744z6bll-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ys3lkb12hz9ydvz89y57zbkhzvdbfqv8-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/81b29l1c9fr6clmp8fsg4xa2hh55dwv6-curl-7.62.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sq2fms8kxyg61i9z2xnvs5x1pfr125im-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/25q2f6p05mxmxn2d4h56ynqc8idgb6cx-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/09zjlncaym6wlhdwaky8xqc8hpfcv2p3-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f5ffsz7sxbx1vcmgvx70ncppmdrc2i2p-autogen-5.18.12.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/whs3isp5h2rnmwjlnnbri4xlysj2vcbd-gnutls-3.5.10.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/q6c2vh0a56vg4kyyibkcj9bcbdk9sm89-libmicrohttpd-0.9.60.drv': 7 dependencies couldn't be built
error: build of '/nix/store/q6c2vh0a56vg4kyyibkcj9bcbdk9sm89-libmicrohttpd-0.9.60.drv' failed
```
