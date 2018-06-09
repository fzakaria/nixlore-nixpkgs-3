From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gnome3: switch to lightdm
Date: Sat, 09 Jun 2018 18:14:17 +0000
Message-ID: <41742.c395988822@nixpkgs.nixlore.dev>
In-Reply-To: <41742@nixpkgs.nixlore.dev>
References: <41742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41742#issuecomment-395988822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41742&attempt_id=2b51b4a6-a0f7-473d-bb14-0de11c240efd)

Attempted: tests.gnome3

Partial log (click to expand)
```
cannot build derivation '/nix/store/rxn5s8vhff14i497vfpzadankpvy2qsg-system-units.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/67rsmhbm7k28qf6y83aqa5c0mzm5hva8-user-units.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/0hpj8jbxyzsxk8gfx1r02ffnwyfgqxwp-etc.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/pgli8zg04ajr8xn1dkbj068nb0b16sqg-nixos-system-machine-18.09.git.c248103.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/aq7y5b2qdx1cbsd1gbrjgf1v5rpk9c86-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yjvmwsxyhgx0wjddxq0xrqawcv5as586-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9zc90lbp0rfg0jymnrc5lwv7afxysikp-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/idzs8g1b7rlgaq61y82wzmrlhf2b82iq-nixos-test-driver-gnome3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f3bfj44c04yx10r357i2lgxfni7g9hb7-vm-test-run-gnome3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f3bfj44c04yx10r357i2lgxfni7g9hb7-vm-test-run-gnome3.drv' failed
```
