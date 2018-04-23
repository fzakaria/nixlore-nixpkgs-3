From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: Restrict `find` to files
Date: Mon, 23 Apr 2018 19:47:00 +0000
Message-ID: <34968.c383699529@nixpkgs.nixlore.dev>
In-Reply-To: <34968@nixpkgs.nixlore.dev>
References: <34968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34968#issuecomment-383699529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34968&attempt_id=cf6b4dc8-8de9-4477-97ad-d8276ed6d40b)

Attempted: fd

Partial log (click to expand)
```
cannot build derivation '/nix/store/2mjd3gxcm7sjmk12n7dq7xwgjg6iiqah-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/5flkiwfjpalrdfnm46aabxcxxv0l0593-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/q36d40py2z6z31qgqsyy23qggd6cv3lw-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9iy4k7pppdh8kqxnz2wp00j0210qlhf9-libuv-1.20.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/c92i5b84kkvyg1lxp8x4lmzmqiyyk0kb-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/ps19i3hi3gdw0zbaiwgz9rmjvcvjq4mg-libgit2-0.26.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/26dylk96z8g1alb7g8pl0d51l9nj1x0c-rustc-1.25.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/ximrzy62nsph8vk7j71dbw2gdf09ckd5-cargo-0.26.0.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/y8glsnniqq31i74rldrrkghxa8szwq46-fd-7.0.0.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y8glsnniqq31i74rldrrkghxa8szwq46-fd-7.0.0.drv' failed
```
