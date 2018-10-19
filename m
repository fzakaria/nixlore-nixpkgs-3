From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Fri, 19 Oct 2018 22:12:14 +0000
Message-ID: <48286.c431514432@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-431514432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=013d1364-336d-4d29-a781-3c60a2093240)

Attempted: dfu-programmer, gcc, newlib, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: avrdudess, opentx, qmk_firmware

Partial log (click to expand)
```
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: Resource temporarily unavailable
builder for '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv' failed with exit code 254
cannot build derivation '/nix/store/s25qjww0mz3rg1i6hc103v1y1w1a4vgw-newlib-3.0.0.tar.gz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fc5cz85aswfp4mqf0z6pyidbbalhwg1r-newlib-3.0.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/pzi01l4dxgqc06z3aq68vyhnv83qvxfw-dfu-programmer-0.7.2.drv' failed with exit code 254
error: build of '/nix/store/fc5cz85aswfp4mqf0z6pyidbbalhwg1r-newlib-3.0.0.drv', '/nix/store/pzi01l4dxgqc06z3aq68vyhnv83qvxfw-dfu-programmer-0.7.2.drv' failed
```
