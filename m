From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: don't add -lintl on musl, either
Date: Fri, 23 Mar 2018 09:23:03 +0000
Message-ID: <37688.c375591281@nixpkgs.nixlore.dev>
In-Reply-To: <37688@nixpkgs.nixlore.dev>
References: <37688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37688#issuecomment-375591281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37688&attempt_id=0342dfa3-1971-4292-8b93-985cc39abb93)

Attempted: gettext

Partial log (click to expand)
```
cannot build derivation '/nix/store/d8sm970qhvc7bccpskassxljhc8mjv6l-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b0i9v7h77af3jsh8bc0l7ldy4xkmmqxj-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zxh38bfsq6jyprwqk3zn8ff62zsjfdxg-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6v02nc32h21wx7233dl3cllyb8dnlxxc-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/axvn9sznzc41c9d4f8awrkr8jzsy0d0m-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3d2ky6wgv4w1bdv5jh9jazgpbyxlx438-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/cdkn3dsl4zbxsrjihwfas6g9cjk24811-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mi12cpd5mszcfrkhrv14c29a4rz16iki-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/ncndrrm6bdpb5b5d59b47qpp1zpj1qk0-gettext-0.19.8.drv': 3 dependencies couldn't be built
error: build of '/nix/store/ncndrrm6bdpb5b5d59b47qpp1zpj1qk0-gettext-0.19.8.drv' failed
```
