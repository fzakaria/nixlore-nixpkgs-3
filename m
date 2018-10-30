From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bison: 3.1 -> 3.2.1
Date: Tue, 30 Oct 2018 18:59:46 +0000
Message-ID: <49454.c434428290@nixpkgs.nixlore.dev>
In-Reply-To: <49454@nixpkgs.nixlore.dev>
References: <49454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49454#issuecomment-434428290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49454&attempt_id=41bb14d5-1fc2-4d5f-9721-8f95e79470e3)

Attempted: nixUnstable

Partial log (click to expand)
```
cannot build derivation '/nix/store/8rygwbw3rs6gg0b8rlxcm0f8lk6vs7f1-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/lg1mvbs1sbix9s0mzcb8axbbp5s92rvg-python-2.7.15.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/akzd1s66m9an4ggdr8wmfrldj5lii13n-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/drrlz3jdffwbp39dj7n0vg34db1i775z-libarchive-3.3.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/n2c6zxfncpmkcq5akpfy197bkzcax7zk-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xmq327phgw2c26mdf9zng2h0ijg04mnb-cmake-3.12.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/yn5ncbw0256ds27czbdmfb4lbdsb8yxr-aws-sdk-cpp-1.6.20.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/qdpwyvr9dal3ks3ycmw0apzss2vfjcld-brotli-1.0.7.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/72bmc199xx8r5yl3asg7b69v0v8iydq8-nix-2.1pre6377_954d1f4d.drv': 21 dependencies couldn't be built
error: build of '/nix/store/72bmc199xx8r5yl3asg7b69v0v8iydq8-nix-2.1pre6377_954d1f4d.drv' failed
```
