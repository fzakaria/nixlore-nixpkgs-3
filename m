From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 1.14.0 -> 2.0.2
Date: Tue, 24 Jul 2018 17:48:20 +0000
Message-ID: <43971.c407493605@nixpkgs.nixlore.dev>
In-Reply-To: <43971@nixpkgs.nixlore.dev>
References: <43971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43971#issuecomment-407493605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43971&attempt_id=13b136fd-148c-4707-82d8-48d89c89eb24)

Attempted: pakcs

Partial log (click to expand)
```
cannot build derivation '/nix/store/p6w4nvh6k88h4hwy2l0yw0kd038rrgbr-syb-0.7.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/db4h4r9kamcvqlx8cxsv24ydnvyqr88l-test-framework-0.8.2.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/bsq6mgsl5jb772bpwph41czi7f2brf2i-curry-base-1.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ycfl2slxl5vxmi6rimgrkbrnpxp9lq2c-set-extra-1.4.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/87v0b0aa6psiq547wcdxn431xyi3pj9p-test-framework-hunit-0.3.0.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/fd870nwklhlff2x9gsrim8zfaxgvxyd3-test-framework-quickcheck2-0.3.0.4.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/fpdbjhsy1ljd542r4j0saf11a1q82n7w-network-uri-2.6.1.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/jwxn74rr1ilc6diab9kv0b964qngsc02-curry-frontend-1.0.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cbcmnias00lkn1ykialb4mlsw5fzfk7a-pakcs-2.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cbcmnias00lkn1ykialb4mlsw5fzfk7a-pakcs-2.0.2.drv' failed
```
