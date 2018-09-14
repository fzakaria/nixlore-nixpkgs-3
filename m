From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CodiMD: init at 1.2.0, add module & test
Date: Fri, 14 Sep 2018 21:48:08 +0000
Message-ID: <46655.c421493235@nixpkgs.nixlore.dev>
In-Reply-To: <46655@nixpkgs.nixlore.dev>
References: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655#issuecomment-421493235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46655&attempt_id=3cafa9e1-8942-4979-b435-b515abf92a3a)

Attempted: tests.codimd

Partial log (click to expand)
```
cannot build derivation '/nix/store/ca52v6crj6x8hq9khssydrpg5zrq2hiv-nixos-system-codimdSqlite-19.03.git.c2b7b3f.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/agsn5xkmjwj44sz6q03g1h7gwjswhz5i-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zhzr75aarqzpdq2ry1i924hx69sy4a1a-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8zjm8g1y6pvv34lg6m564607ybb4vbc8-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k7w4xv12a0pyyzgmcxypcnb2mklwlpbn-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mx6zyil863smna3k5480awh4w3dmbmy1-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zbmahasmy3qnaxi5f2nvwhvv7c4r5dl6-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5iyf2nh7pxnjjvwi0gr1mjxd5rnrdl7x-nixos-test-driver-codimd.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8z2a9p6nckblzyp0dr5hzcg2ya7fc9vf-vm-test-run-codimd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8z2a9p6nckblzyp0dr5hzcg2ya7fc9vf-vm-test-run-codimd.drv' failed
```
