From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmanage: fix build
Date: Thu, 01 Mar 2018 17:41:30 +0000
Message-ID: <36164.c369670832@nixpkgs.nixlore.dev>
In-Reply-To: <36164@nixpkgs.nixlore.dev>
References: <36164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36164#issuecomment-369670832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36164&attempt_id=f67c5c32-978d-4afb-a375-b86a2d5db0a5)

Partial log (click to expand)
```
cannot build derivation '/nix/store/vxmpamlfmpd1jiir2qa5sr5dlnw7yslf-system-units.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/yavhjwwbyrbb58bgwws0x03q12jwb76f-user-units.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/37m9yhm89lybxxgn3kg5bpivv67jf3ck-etc.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/v73ld84grd10krmgbissq3yxi04kji2h-nixos-system-one-17.09.git.db3b01b.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/lr5dkagf4l8yqf52swz1vxjf5jvah0jc-reginfo.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/53i07qpzkjjnpax7cqzlz30r6icgkr3v-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k4f24xzacfc09cd0h68pa7s0z4g2viac-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hi45x31kc3yhfgs55r4rrzvrxb1z93m1-nixos-test-driver-pgmanage.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/49dwvy6l3m7gnh2i6cjksrp0n7402l2s-vm-test-run-pgmanage.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/49dwvy6l3m7gnh2i6cjksrp0n7402l2s-vm-test-run-pgmanage.drv' failed
```
