From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thttpd: 2.27 -> 2.28
Date: Wed, 28 Feb 2018 19:32:26 +0000
Message-ID: <36057.c369355781@nixpkgs.nixlore.dev>
In-Reply-To: <36057@nixpkgs.nixlore.dev>
References: <36057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36057#issuecomment-369355781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36057&attempt_id=716385ed-8991-43eb-99c9-9506ed3cf3be)

Partial log (click to expand)
```
cannot build derivation '/nix/store/561dgxyb771m4q231jnhvv7rcpa0hj0f-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/35zc68kgczcrnvw63d2fgjcmhpyyib4a-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jpqx7bkrpqisd8zk02kmp7v59wfg7ih5-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/416krb43792icdz5nh8mhzp2832q2d1a-nixos-system-sm-18.03.git.617c1d2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/q6vwd4zfppzb4g4kdnv0z6vphpmzrcvc-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y94qip52i5zrwl5a9j0ykmj3z54l8wbz-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1dmr3i13nyzxdicw4srhbk5ff5fw1ngv-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q1lqx6jwzaaxqahjwd8xkxghr22iyxiw-nixos-test-driver-smokeping.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ic4lr080fq9apzi1my9zwyzz0y9sv2cz-vm-test-run-smokeping.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ic4lr080fq9apzi1my9zwyzz0y9sv2cz-vm-test-run-smokeping.drv' failed
```
