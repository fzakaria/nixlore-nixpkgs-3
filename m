From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.12.2 -> 5.12.3
Date: Sat, 17 Mar 2018 23:17:13 +0000
Message-ID: <36870.c373960017@nixpkgs.nixlore.dev>
In-Reply-To: <36870@nixpkgs.nixlore.dev>
References: <36870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36870#issuecomment-373960017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36870&attempt_id=91572c25-1539-4c05-9b56-087a4ba5bfd6)

Attempted: tests.plasma5

Partial log (click to expand)
```
cannot build derivation '/nix/store/fl0q8lw9lgv4qaijdxfr8nd2fipv2rja-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7d4xikvi7vjmkhvv8mnm6g1sl5wi4jai-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m4pwn13h996jwjmz56vdgifahhb8rk3i-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6mzvll1vn2djjh5d2ixpzblxm5z1hvnb-nixos-system-machine-18.09.git.ae33cad.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fv90wrig1cfpgq9fn90bs94a7l1abaxb-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k0c1p481qvxzcaggjxra5x9s3fc3bwwi-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/66ic8kmnnf0gqqmqr8r55yh221v7c6p2-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jm11xm8xrmmn3ymrbn9h7vmc1s57q32h-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x1zh78glnyr58ndvajallq7r6k81r2j7-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x1zh78glnyr58ndvajallq7r6k81r2j7-vm-test-run-plasma5.drv' failed
```
