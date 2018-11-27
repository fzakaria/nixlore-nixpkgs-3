From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: disable parallel check, fix
Date: Tue, 27 Nov 2018 17:17:35 +0000
Message-ID: <51120.c442142260@nixpkgs.nixlore.dev>
In-Reply-To: <51120@nixpkgs.nixlore.dev>
References: <51120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51120#issuecomment-442142260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51120&attempt_id=ca2e5cc1-90f1-4d9d-88f3-40b8e5169b0a)

Attempted: libical

Partial log (click to expand)
```
cannot build derivation '/nix/store/a5bd4drm9dlnwvsim8k3vwrs357iq1yk-libtiff-unstable-2018-11-04.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/my97i3npynvnickiv3ncni2y5dx60r6d-lcms2-2.9.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3fak1w7k4inprxdwanxifvbyilcrfg8x-libwebp-1.0.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/k3hyz8023kzpzcm54xydj66s6f4v5yvf-gd-2.2.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/p8852w5wv0ni1ydh2xlr8rffiv6i9bnh-libmng-2.0.3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/x0rf9csx98k8m6x1p3my9cz8rrc15vfv-libdevil-1.7.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/wdjnxhcwsfrrmxkpfjyhpzxmkrmqyvxz-graphviz-2.40.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/rwrs2ys2z9snppx21fw1fz39m3bcx8zn-vala-0.38.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/yxm76bvxk2vx4b2fgpry00zvgsww9pyy-libical-3.0.4.drv': 16 dependencies couldn't be built
error: build of '/nix/store/yxm76bvxk2vx4b2fgpry00zvgsww9pyy-libical-3.0.4.drv' failed
```
