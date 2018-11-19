From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 03:16:21 +0000
Message-ID: <50527.c439759632@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439759632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=d07e0f30-a556-4808-9a67-ce3b0ca063b6)

Attempted: meson, ninja

Partial log (click to expand)
```
cannot build derivation '/nix/store/izwwqcv1dhc13ywlb1k33q4yn7sdsm9m-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5j3p76750crbnc8p6rjff741kk513yya-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3zyga9vikfqsxq9kbsvgv2s0ygdbsr1r-ninja-1.8.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/m99lf43y7snjar14j8j8wixrg24d0kx6-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/n65m1qj9dkw4b9pzb5j51viknxnq5zbm-python3-3.7.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/kix9rp51yrnadx3h3hwybqzhjdk1h0j4-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qg3fisjs8gwzdb4kfq14gv1jwxpfqr7i-python3.7-bootstrapped-pip-18.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/y2fp2yh6i8qkinc2mbrqy35rzi8p5zqv-python3.7-setuptools-40.4.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xs3jnwy409pygiqyv9rwqcmpm5a1s5s9-meson-0.48.2.drv': 9 dependencies couldn't be built
error: build of '/nix/store/3zyga9vikfqsxq9kbsvgv2s0ygdbsr1r-ninja-1.8.2.drv', '/nix/store/xs3jnwy409pygiqyv9rwqcmpm5a1s5s9-meson-0.48.2.drv' failed
```
