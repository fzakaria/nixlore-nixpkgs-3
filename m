From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmrt, vaapi-intel-hybrid, vaapiIntel: init at 1.0.6, init at 1.0.2, add enableHybridCodec option
Date: Wed, 27 Jun 2018 20:23:11 +0000
Message-ID: <42673.c400816492@nixpkgs.nixlore.dev>
In-Reply-To: <42673@nixpkgs.nixlore.dev>
References: <42673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42673#issuecomment-400816492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42673&attempt_id=f9fdd765-b7a6-4bfe-93c8-dc925dd3d4cd)

Attempted: cmrt, vaapi-intel-hybrid

The following builds were skipped because they don't evaluate on aarch64-linux: vaapiIntel

Partial log (click to expand)
```
make[3]: *** [Makefile:851: libcmrt_la-debugger.lo] Error 1
make[3]: Leaving directory '/build/cmrt-1.0.6/src'
make[2]: *** [Makefile:1076: all-recursive] Error 1
make[2]: Leaving directory '/build/cmrt-1.0.6/src'
make[1]: *** [Makefile:591: all] Error 2
make[1]: Leaving directory '/build/cmrt-1.0.6/src'
make: *** [Makefile:433: all-recursive] Error 1
builder for '/nix/store/v5a3f7pnfhc4bj7wraz0gdls92842dwv-cmrt-1.0.6.drv' failed with exit code 2
cannot build derivation '/nix/store/kkr0nz8jj6cb7g9fmg26kvaaizygahxz-intel-hybrid-driver-1.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kkr0nz8jj6cb7g9fmg26kvaaizygahxz-intel-hybrid-driver-1.0.2.drv', '/nix/store/v5a3f7pnfhc4bj7wraz0gdls92842dwv-cmrt-1.0.6.drv' failed
```
