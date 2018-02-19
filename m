From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: labels part 2
Date: Mon, 19 Feb 2018 14:38:08 +0000
Message-ID: <34795.c366711422@nixpkgs.nixlore.dev>
In-Reply-To: <34795@nixpkgs.nixlore.dev>
References: <34795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34795#issuecomment-366711422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34795&attempt_id=f98d056c-7d67-4dab-9cae-072476a4097a)

Partial log (click to expand)
```
cannot build derivation '/nix/store/d1j6cbrqdf9z32y8hpkdgwfgx4s74l0m-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/689az3frd9hpv6sdd3zifc2myfk9fafz-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ny3sm5x9kx3dibn5bgkfikzp6l63i680-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zp4pm3zhy2gm7911bdnw6m6h7miinpsd-nixos-system-machine--18.03.git.a2eb959.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1ylnx0fjb3rgf2hvzlyi42slcxfcszsk-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d1n3spnpwxad5r3mm7qn7hy5qr04z5yv-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g4c5v6mfy9g13m2329z7jiv5nmxa4lv0-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yrs40q9jg9pmg81yjrkrqyddjdijcj78-nixos-test-driver-installer-simple.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m45byx5va2dnbdb8rx8zxvzwi6kj3ms1-vm-test-run-installer-simple.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/m45byx5va2dnbdb8rx8zxvzwi6kj3ms1-vm-test-run-installer-simple.drv' failed
```
