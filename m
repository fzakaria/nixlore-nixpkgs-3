From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docutils: fix python3 build
Date: Wed, 21 Nov 2018 22:46:40 +0000
Message-ID: <50886.c440836129@nixpkgs.nixlore.dev>
In-Reply-To: <50886@nixpkgs.nixlore.dev>
References: <50886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50886#issuecomment-440836129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50886&attempt_id=5f433ed0-14aa-4ad3-b60d-25d89f019a64)

Attempted: python3Packages.docutils

Partial log (click to expand)
```
cannot build derivation '/nix/store/63p45rcx1lrbwnlag15mpkxvs150d7a7-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nvnmlpi78k3f505m5aydk0rhx5m6apii-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nj8hhjh47zqykn9dq4lrwfgx7q69fn9d-ninja-1.8.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9d2bljywa8zr2r7k1lcshvjpi2d938rl-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/g40fd5kc6wyy7lxa4cazppyq4vvdqdgc-python3-3.7.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/ifz1pzgb9vwb1djs5skxcswf0bw81q1m-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/whk0z66j59g7n192wrf5zqc2g7ix5wcv-python3.7-bootstrapped-pip-18.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9c0i3kacv4xgnj5rcpgpccjyj0zxaisn-python3.7-setuptools-40.4.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1jvync1iq4zra9imsb1cbmy6jfxxrmjz-python3.7-docutils-0.14.drv': 6 dependencies couldn't be built
error: build of '/nix/store/1jvync1iq4zra9imsb1cbmy6jfxxrmjz-python3.7-docutils-0.14.drv' failed
```
