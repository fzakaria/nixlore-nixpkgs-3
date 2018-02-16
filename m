From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-common: Add CFS_BANDWIDTH
Date: Fri, 16 Feb 2018 16:13:50 +0000
Message-ID: <35043.c366280569@nixpkgs.nixlore.dev>
In-Reply-To: <35043@nixpkgs.nixlore.dev>
References: <35043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35043#issuecomment-366280569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35043&attempt_id=e1194bc0-5d2d-4b1d-a5ca-d8579b91491f)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/lrl4fmdrcjjfr1azywx10vy5hnbm4j6w-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0w17n7m8caycxrgcajdcaryyfxnjxrs9-stage-1-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zii7cfim5zqz6004i0v0ns27xjw2ca9m-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c6q4i6d2yii2cgn0c7ab6q64pvw80bs6-nixos-system-machine-18.03.git.6c424b5.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/hrspwxjp0p576pgpnggwa1zfazg4vj61-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/lhrg59yzgxxrcmrla0cjsvb25lz520pf-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/cdh3lc6xybpi02p6ilhk5qgw6va4ak4j-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/amfnwfd949c03fqas9cxfa0rm4l69q9a-nixos-test-driver-kernel-latest.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/19ckckq22dk06s67bri0zag1c99vw0w4-vm-test-run-kernel-latest.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/19ckckq22dk06s67bri0zag1c99vw0w4-vm-test-run-kernel-latest.drv’, ‘/nix/store/qsd3j48imrxcfv2dkzf0gm6iydknzacv-vm-test-run-kernel-lts.drv’ failed
```
