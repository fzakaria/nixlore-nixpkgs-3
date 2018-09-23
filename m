From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: disallow cc in perl
Date: Sun, 23 Sep 2018 06:34:48 +0000
Message-ID: <47207.c423795366@nixpkgs.nixlore.dev>
In-Reply-To: <47207@nixpkgs.nixlore.dev>
References: <47207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47207#issuecomment-423795366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47207&attempt_id=02d8972b-d122-487e-81a9-2456b9581d5e)

Attempted: perl

Partial log (click to expand)
```
cannot build derivation '/nix/store/jc1hhs62vmfshxw92k39nzky0zjf106y-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ld6ni9j7c2sp1mkwsr3vzirizdbgbjhn-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/46h26apj33kxhap9hvbaycghghlk7dw5-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n6mz8hl1q04vwgcfbhvwrh64a000m1x6-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p81zfs6asak3v486vq5n1dnq5h7a9d8b-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2jwhamy3nrb1yr8ny50g4vhwr854khff-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4ab5h2xix4j4xaknsd880s8ggxgw15ny-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/w66j5r7j6lxpd6nnzdyd1wx8h1whwwih-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/x72nnb60d6gv0i8z5f2h9drykps65l13-perl-5.28.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/x72nnb60d6gv0i8z5f2h9drykps65l13-perl-5.28.0.drv' failed
```
