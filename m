From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Tue, 20 Nov 2018 01:43:59 +0000
Message-ID: <50527.c440106079@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-440106079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=936c4f5f-8e84-4f44-99a0-6b7aedf41439)

Attempted: cmake, meson, ninja

Partial log (click to expand)
```
cannot build derivation '/nix/store/nvnmlpi78k3f505m5aydk0rhx5m6apii-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/60pnfr7mwnc9p934kyhm5vl357n36g6y-cmake-3.12.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/nj8hhjh47zqykn9dq4lrwfgx7q69fn9d-ninja-1.8.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9d2bljywa8zr2r7k1lcshvjpi2d938rl-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/g40fd5kc6wyy7lxa4cazppyq4vvdqdgc-python3-3.7.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/ifz1pzgb9vwb1djs5skxcswf0bw81q1m-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/whk0z66j59g7n192wrf5zqc2g7ix5wcv-python3.7-bootstrapped-pip-18.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9c0i3kacv4xgnj5rcpgpccjyj0zxaisn-python3.7-setuptools-40.4.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/b29065aij7w8dswxjy7g2a6hd7jxwbnm-meson-0.48.2.drv': 9 dependencies couldn't be built
error: build of '/nix/store/60pnfr7mwnc9p934kyhm5vl357n36g6y-cmake-3.12.1.drv', '/nix/store/b29065aij7w8dswxjy7g2a6hd7jxwbnm-meson-0.48.2.drv', '/nix/store/nj8hhjh47zqykn9dq4lrwfgx7q69fn9d-ninja-1.8.2.drv' failed
```
