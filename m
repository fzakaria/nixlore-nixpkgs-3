From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.22 -> 5.7.23
Date: Thu, 09 Aug 2018 19:56:27 +0000
Message-ID: <44740.c411877625@nixpkgs.nixlore.dev>
In-Reply-To: <44740@nixpkgs.nixlore.dev>
References: <44740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44740#issuecomment-411877625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44740&attempt_id=071f7061-9c74-4e4b-9701-4fe6680e32b1)

Attempted: tests.mysql

Partial log (click to expand)
```
Checking that all programs called by absolute paths in udev rules exist... OK

cannot build derivation '/nix/store/gj708f1c5cy3dwl9ncw22pav18dn2xq6-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/94rfs76myzv0sf9gh74mhmd6zpvcld5s-nixos-system-master-18.09.git.a65c0df.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/32cqxi6zrl227gy8azk948qalzzc4ih9-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ph4is8r5xffpxr44b5r713mznqnwic9w-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b01qa70b3bvsg72azrlpq6a3rplc80d0-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zacr933jzwx3gdc62hnpif4qhm73gr73-nixos-test-driver-mysql.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c1yabc75gx288cwj3p7jg94z47vwwhhh-vm-test-run-mysql.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c1yabc75gx288cwj3p7jg94z47vwwhhh-vm-test-run-mysql.drv' failed
```
