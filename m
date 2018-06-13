From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Wed, 13 Jun 2018 10:13:40 +0000
Message-ID: <41915.c396887451@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-396887451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41915&attempt_id=89cb9172-ac23-4aa4-99cf-50e0e16d5961)

Attempted: libxml2.static

Partial log (click to expand)
```
cannot build derivation '/nix/store/gc1vc4r55ivlmqp5ivzpnv7rg1fcswzi-libtool-2.4.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fkr6clwqyvhhk6i6cflj4vp8ypvd9j6h-hook.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ixs4lxyzddx2kj2wl0hlbdp4hwl52g9v-flex-2.6.4.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/i8mq3y9lg4099pkqbq8jiq0d6gp3lh08-bootstrap_cmds-dev-tools-7.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jzgzacb1p4awjk49sfdxwkkarvd7d37g-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/29qmchf2p6k4ai8gfiznfw1l4zrvlgya-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jizrjpqa425s29khxq40j55a2k55m17v-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/jllm5difcidmgjfvvinhwsj6s30qlip7-python-2.7.15.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/vkazax5spgmy1zdf21dynpkp01mjcbb6-libxml2-2.9.8.drv': 3 dependencies couldn't be built
error: build of '/nix/store/vkazax5spgmy1zdf21dynpkp01mjcbb6-libxml2-2.9.8.drv' failed
```
