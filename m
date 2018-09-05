From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Wed, 05 Sep 2018 18:40:38 +0000
Message-ID: <46108.c418837178@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-418837178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46108&attempt_id=563a8b76-afda-452e-b5be-70c291c41a25)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/5nlybjij7qvxaf9wj8zmd06j4f1fksj6-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z8ihiai14dik7af92k18a4ymygmvxksa-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hbcf7dzg9ajhkwsvx9cxjp143w02814q-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1zkyfc7cmkd6lg475777m3kjbm6y19ra-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/11cc22sh46nv3qfyv6b0mbf31chz724d-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0ax7048h5k873ghkgj22nzdarw215xh4-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/vxhj0jwm82dbw43bpykalzbmifgv1xpy-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hnjimxn482yismhqqic3psvvp5f4in86-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/kvz4sdp8s9xd4bcy1wkv4xqx3lqfnkas-stdenv-linux.drv': 23 dependencies couldn't be built
error: build of '/nix/store/kvz4sdp8s9xd4bcy1wkv4xqx3lqfnkas-stdenv-linux.drv' failed
```
