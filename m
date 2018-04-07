From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Sat, 07 Apr 2018 20:40:52 +0000
Message-ID: <38563.c379497766@nixpkgs.nixlore.dev>
In-Reply-To: <38563@nixpkgs.nixlore.dev>
References: <38563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38563#issuecomment-379497766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38563&attempt_id=f21ca8b4-cca7-4855-a7b1-5aa28d704a88)

Attempted: gdbm

Partial log (click to expand)
```
cannot build derivation '/nix/store/l307ckyrpx1qlwim388p68jcbhw26li2-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/sr0dfw94rhn9s7xs4s4h97129qa8vw04-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vqjv11z46z4svzqppj89prr40l17kvzv-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wdj690x9mlnwa2nf0r0z4x1sj9kpd0qi-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/k474n0isss27kj5vayxpqsknrbni0197-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ylbsrd6ykpj93gyyax1y9806035qafb9-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zgywqhsxhd152a7ylmb5f8q77kxbnifg-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/wbgc7dwf5zps1cxk1iwbjbp7006wldvv-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/j6h8l6c7kncj50ii2pkgaf408jny0cck-gdbm-1.14.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j6h8l6c7kncj50ii2pkgaf408jny0cck-gdbm-1.14.1.drv' failed
```
