From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: fix CVE-2017-15132
Date: Thu, 01 Feb 2018 04:36:38 +0000
Message-ID: <34483.c362156077@nixpkgs.nixlore.dev>
In-Reply-To: <34483@nixpkgs.nixlore.dev>
References: <34483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34483#issuecomment-362156077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34483&attempt_id=none)

Partial log (click to expand)
```
cannot build derivation '/nix/store/mxji31xfx63iak66h09l8nn29yjlnay4-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ld14c9swgnd7zlsw07i15dskn2kkjwrs-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i1k7bz9r2vmnhsk62rpydr759rjl3li2-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ffw64ivlasmjbxawzx4gsh0w3c51659h-nixos-system-machine-18.03.git.e27e026.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/80qa8nslrlnjppq67k7xjgsz80hsn7l7-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vkkinhgsm58nmjqb87dc9jdjyjv3n52p-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i2bj9l32lympy6v8wly2gkkycra9gx0m-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wwcn0hi9wkn8xgzb5x505pw3xjkbh46q-nixos-test-driver-dovecot.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7cawlmqrwjaaz138msl0b7f3a9fgk1a9-vm-test-run-dovecot.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7cawlmqrwjaaz138msl0b7f3a9fgk1a9-vm-test-run-dovecot.drv' failed
```
