From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 3.1.6 -> 4.0.1
Date: Fri, 09 Mar 2018 17:34:14 +0000
Message-ID: <36620.c371884408@nixpkgs.nixlore.dev>
In-Reply-To: <36620@nixpkgs.nixlore.dev>
References: <36620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36620#issuecomment-371884408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36620&attempt_id=67cb6eae-3aa2-4220-b256-d9325d265269)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/scy2b1l8ds5cbsqd9m89wyz0l25gnlla-diffutils-3.6.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/q0hq8k0v1jhn4dvyh7s1yfzlrxgv5wah-ed-1.14.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/fxigdglmgip1i6cfvg5xp5gc2lkpa8nv-findutils-4.6.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/k6vlqby3hrs6mz2n73qazmxk0ki6s4l8-gcc-wrapper-7.3.0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/ns9kzdc62k2pfxd44lcj2ia40dlhjfii-patch-2.7.6.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/1mfcfg5l8d3ahf6rs39ljl4mp8brwmsp-stdenv-linux.drv’: 23 dependencies couldn't be built
cannot build derivation ‘/nix/store/z7ki6w425f0kgj2rk3av1n6mbf58pxz3-gnum4-1.4.18.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/8gvayndrxjyxkdrvczinyrkd5z8j4rv2-gmp-6.1.2.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/mrixwxxg5xxsiny2hcr2nwjg94bj3m68-mpfr-4.0.1.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/mrixwxxg5xxsiny2hcr2nwjg94bj3m68-mpfr-4.0.1.drv’ failed
```
