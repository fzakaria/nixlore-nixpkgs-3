From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.12.2 -> 5.12.3
Date: Sat, 17 Mar 2018 18:19:10 +0000
Message-ID: <36870.c373941537@nixpkgs.nixlore.dev>
In-Reply-To: <36870@nixpkgs.nixlore.dev>
References: <36870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36870#issuecomment-373941537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36870&attempt_id=a302ba3a-0d9c-41e9-baf3-49b674d9f7ee)

Attempted: tests.plasma5

Partial log (click to expand)
```
cannot build derivation '/nix/store/90ihnah1ziqr6vi41kkwpbc0pvx39h2g-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/p6457yn9brifv2nq2fn7s0ic5fbm4ick-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w0f7kr2kic92cwmcxj95cxwzhcmwarwh-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/qn38ffh04kskjxa2vl2n48rxsf3fjp13-nixos-system-machine-18.09.git.51fcf24.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zhq390phi9p2ll5mfljwd24rv950dx4n-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/76817y565ilrpjrhbyrjngqcm13kn4a3-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g5vy5x55hmj8rfarnjn36l1a7fgfjzkj-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c9v8xl4zvgg7lvs34c5z4v7dmpjxppvb-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m1phdyxrphasfk43sj8wygyr6bjzjc91-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/m1phdyxrphasfk43sj8wygyr6bjzjc91-vm-test-run-plasma5.drv' failed
```
