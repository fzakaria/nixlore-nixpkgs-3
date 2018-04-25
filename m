From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.90 -> 4.91
Date: Wed, 25 Apr 2018 18:15:10 +0000
Message-ID: <39497.c384383627@nixpkgs.nixlore.dev>
In-Reply-To: <39497@nixpkgs.nixlore.dev>
References: <39497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39497#issuecomment-384383627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39497&attempt_id=1de0cd70-66e3-4645-a53a-e1f4b44cb7e4)

Attempted: tests.ecryptfs

Partial log (click to expand)
```
cannot build derivation '/nix/store/pnlbg9ci0ab232pif3v0g5m7nclbz5b9-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kkxqb76w5vc9vvs9lx8lg5cfxydk50zn-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/smhmzyrnvc9942b09ymljz304wrlxs5l-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/31c540lpw5h4r7ikpjkcq9kz685h4s2a-nixos-system-machine-18.09.git.25e937e.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mjms89qhc4dn2s7v6v7zn6ncjn8v2a9l-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/25wh289faj253znmvv4w7x9470sk5682-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kl991472q8rzqgva1zg2rdla9in26mvh-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yxydxfkizrv5k0a7r3d0m137imwfc0ww-nixos-test-driver-ecryptfs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nhxmjwd23hgsx7gpmg2cb2pfvsab2mxl-vm-test-run-ecryptfs.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/nhxmjwd23hgsx7gpmg2cb2pfvsab2mxl-vm-test-run-ecryptfs.drv' failed
```
