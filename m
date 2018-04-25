From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq: 3.6.15 -> 3.7.4
Date: Wed, 25 Apr 2018 06:44:50 +0000
Message-ID: <39466.c384177706@nixpkgs.nixlore.dev>
In-Reply-To: <39466@nixpkgs.nixlore.dev>
References: <39466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39466#issuecomment-384177706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39466&attempt_id=d68b13e4-d318-415f-9d11-f139ae3bd46b)

Attempted: tests.rabbitmq

Partial log (click to expand)
```
cannot build derivation '/nix/store/m6s9q319rjj9qqxriphn2hnhzz98swvr-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lsw7mmxypsni87s66vfazrbc1za2zj0d-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cxa0kvg647xc70r42g74k5wycb02a30h-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/q20c1a40mdvzwrl71fx88s3618mvqxkk-nixos-system-one-18.09.git.c01e4a4.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/vkld5v9vfvn6hqlh5ih4sd3jmmc1qx5m-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wzxxmcg7mhs59p8jpprjvga4zzrzk26x-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nhkl1rw8zyvhgvm8cdxj8h3k16879f2r-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w57dx5d92b05ws79ydw6wha9nrmckv2q-nixos-test-driver-rabbitmq.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pjr2mg65k3gcb3fbjf3yhdq7wyn36i0i-vm-test-run-rabbitmq.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pjr2mg65k3gcb3fbjf3yhdq7wyn36i0i-vm-test-run-rabbitmq.drv' failed
```
