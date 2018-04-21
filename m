From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.nspawn: fix missing suffix
Date: Sat, 21 Apr 2018 20:53:30 +0000
Message-ID: <27117.c383329112@nixpkgs.nixlore.dev>
In-Reply-To: <27117@nixpkgs.nixlore.dev>
References: <27117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27117#issuecomment-383329112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27117&attempt_id=bd3f9a55-0d28-409a-a312-345b5a564ffc)

Attempted: tests.systemd

Partial log (click to expand)
```
cannot build derivation '/nix/store/7rs76yyzh3mk16szy62qisaw8vz4dmhh-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6c4pwhsc261y2vs7zc0k9iffdvw34kw7-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3rrynni5rxzzm09v3cr1yc400wiv744m-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jilgjy09lckzrqnzcq82k20b7r6ipg4b-nixos-system-machine-18.09.git.abf05f1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/k4ay996c426yrg0xkan6azspj63m2vgb-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ajd69i5fc2il575j8d0xv8rz1mcc7ffp-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/21awjgl7mhpp7xq8sm62gnvv3djq2qmg-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4mbjbzsjp3agpxjrlz33y5ag693lrai2-nixos-test-driver-systemd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y27v0cxmv4ijn359s6fv36ixg046fifa-vm-test-run-systemd.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y27v0cxmv4ijn359s6fv36ixg046fifa-vm-test-run-systemd.drv' failed
```
