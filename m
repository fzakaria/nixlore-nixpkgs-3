From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc6: 6.4.0 -> 6.5.0
Date: Tue, 30 Oct 2018 14:59:12 +0000
Message-ID: <49455.c434335459@nixpkgs.nixlore.dev>
In-Reply-To: <49455@nixpkgs.nixlore.dev>
References: <49455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49455#issuecomment-434335459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49455&attempt_id=4ef15402-4d1b-4cb3-82a8-563e0691a909)

Attempted: pkgsMusl.gcc6

Partial log (click to expand)
```
cannot build derivation '/nix/store/64wsw0sifii5d2g0218j23cr0ld5h4yl-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/nfrnr2pm027da5bq0msvxgrclry770l4-libssh2-1.8.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3z7q8f0kddcc8rk0fndx58ar4wawldvh-mpfr-4.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jbkmvni49bnv8smag0v33925hc79lncf-nghttp2-1.34.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/iid6hkqnqssh52bhjn8825igyiqvpmvp-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/c8lbrh62kif1636fc3glsqqskgmx3fjs-libmpc-1.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rvvfzankwfgam07zz0jfb2l1l9dk9c0k-gcc-6.5.0.tar.xz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/srzfjp2grm468yq69dz127vxywxpa6h5-gcc-6.5.0.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/zc77l2zpdz6yz3gf06g0321f51rdwjyq-gcc-wrapper-6.5.0.drv': 7 dependencies couldn't be built
error: build of '/nix/store/zc77l2zpdz6yz3gf06g0321f51rdwjyq-gcc-wrapper-6.5.0.drv' failed
```
