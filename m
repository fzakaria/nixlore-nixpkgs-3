From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Thu, 30 Aug 2018 11:46:38 +0000
Message-ID: <45744.c417290684@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-417290684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=50486e43-398c-4416-8047-40b734027015)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/ks0xjq5gfb2gmnzhvy9zh0b02wczd8a8-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/032hwidp9yyymfp9mi69m39fa9hmbsqm-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hwik710wq9x15jk4dgn1xh24z0v18jlh-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zw9wf254gxcn0a224ksqp1ksnrvshbai-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g2p3sz1qldqjwawpk3c7mqnjyayk5v9x-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k438gp6mxbpi1qfdpi995m50addsa8cd-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6zr2zsc2yis0ih9gp30fndxjb72w5pcf-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ri4vrlwdxj4m6134fm69i2jznfqsip6s-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qfzy3bc32gfvhqnbgpri4n16c5zzz99q-stdenv-linux.drv': 23 dependencies couldn't be built
error: build of '/nix/store/qfzy3bc32gfvhqnbgpri4n16c5zzz99q-stdenv-linux.drv' failed
```
