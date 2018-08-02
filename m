From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix libgpg-error cross build on armv7
Date: Thu, 02 Aug 2018 03:26:34 +0000
Message-ID: <44275.c409793952@nixpkgs.nixlore.dev>
In-Reply-To: <44275@nixpkgs.nixlore.dev>
References: <44275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44275#issuecomment-409793952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44275&attempt_id=ae940868-7233-4895-b69d-554d2acf9bf1)

Attempted: pkgsCross.armv7l-hf-multiplatform.libgpgerror

Partial log (click to expand)
```
post-installation fixup
patching script interpreter paths in /nix/store/qlmqrvqw4yl7g075fv336z98nwhn091a-armv7a-unknown-linux-gnueabihf-stage-static-gcc-debug-wrapper-7.3.0
building '/nix/store/yk7dh07cplir5z3cg77akci2ncacs2js-stdenv-darwin.drv'...
cannot build derivation '/nix/store/415xibxgi1mxgp37qfmrvd7va0kk8pcd-glibc-2.27-armv7a-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a03d4ws1ln04h0qnvhmkylp92awc2hzl-armv7a-unknown-linux-gnueabihf-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ahxnwxvz6iq3h1pwhb3ls1r4wdn1iw00-armv7a-unknown-linux-gnueabihf-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jlhvxz6f3fli1kc3vr90sn4liwzz0wj3-armv7a-unknown-linux-gnueabihf-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g74wfvsdffhnngvsw8cr2bj6dnznplz1-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0jbwiyk545har1ag75kvy1ks43fckgiy-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0jbwiyk545har1ag75kvy1ks43fckgiy-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf.drv' failed
```
