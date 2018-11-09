From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.4.1 -> 0.4.2
Date: Fri, 09 Nov 2018 09:20:26 +0000
Message-ID: <49997.c437299494@nixpkgs.nixlore.dev>
In-Reply-To: <49997@nixpkgs.nixlore.dev>
References: <49997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49997#issuecomment-437299494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49997&attempt_id=66ad9cab-1319-4b11-992a-16ae39675d62)

Attempted: psc-package

Partial log (click to expand)
```
cannot build derivation '/nix/store/wzv4d4iw3gmw67fyg944yfr4zrcx80wc-quickcheck-instances-0.3.19.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/cl2pqz4kn1micja7jn5z5wrifv84avxd-aeson-1.3.1.1.drv': 25 dependencies couldn't be built
cannot build derivation '/nix/store/qpmah9vv4yahwnarsicx35rpgbvfqf8k-profunctors-5.2.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/gxbaxkxssspq0nnd9q4bq9yc5pgaif4m-semigroupoids-5.2.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/vcmlhrd46q73yiy879jbn15c2ifr1g9j-aeson-pretty-0.8.7.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5brfxlw2pkzafyrq1hyicq284gn616qz-either-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/hiqpya3mp168qi7rqp3yvknyvjc6jnv5-foldl-1.4.5.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/d8sfpnc65l4wmhsxqc3jg039238z1whi-turtle-1.5.12.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/6inqmp21sb4frk4p9x0px286dgsgqfm8-psc-package-0.4.2.drv': 8 dependencies couldn't be built
error: build of '/nix/store/6inqmp21sb4frk4p9x0px286dgsgqfm8-psc-package-0.4.2.drv' failed
```
