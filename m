From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] php: 7.2.10 -> 7.2.12, 7.1.22 -> 7.1.24 (CVE-2018-17082)
Date: Wed, 28 Nov 2018 00:39:33 +0000
Message-ID: <51092.c442273888@nixpkgs.nixlore.dev>
In-Reply-To: <51092@nixpkgs.nixlore.dev>
References: <51092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51092#issuecomment-442273888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51092&attempt_id=12d7518f-e14a-4757-8123-18022374bfcb)

Attempted: tests.elk, tests.owncloud

Partial log (click to expand)
```
cannot build derivation '/nix/store/5vf4s2zhvpcb9i73xky429ggbsvnq62p-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/599ki2dl4zbrdnk5z2mrgbsnn3n77whd-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8v4wd3qcmqgmx4dh8q8dbly000pzz75p-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lpzv6q4xpvj28kzkkzxdbsqhi0pgpsmb-nixos-system-web-18.09.git.ed95bca.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/x6skymn4k2987g5miq3884aj75h0zawk-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i7xm8bppv2fgwg636s924la06l9c4a4i-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9zrww39nzxq32s6vy3da3h4jmq3jadrd-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zwi6kg59xq08fwb3asqr2vza4jb9aaa4-nixos-test-driver-owncloud.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xc2vhp3m15rl1sndv3fyzqj6ld3vvs06-vm-test-run-owncloud.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xc2vhp3m15rl1sndv3fyzqj6ld3vvs06-vm-test-run-owncloud.drv' failed
```
