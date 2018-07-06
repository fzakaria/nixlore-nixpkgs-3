From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.0 -> 5.13.2
Date: Fri, 06 Jul 2018 04:00:54 +0000
Message-ID: <42768.c402919044@nixpkgs.nixlore.dev>
In-Reply-To: <42768@nixpkgs.nixlore.dev>
References: <42768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42768#issuecomment-402919044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42768&attempt_id=7a937c0f-06af-47a3-9de2-ea0fd71bb27c)

Attempted: tests.plasma5

Partial log (click to expand)
```
cannot build derivation '/nix/store/3i97xf3pwawlwzanh8qndl8c90baflq3-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ayv36qh52nap28n92i2hcbpwwfnpcd0k-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3j6kp97zncayc9vbxgfjl1phcfnpf8j3-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/l1v43xhlps8jhxshh0ksdm1aavcjpvbd-nixos-system-machine-18.09.git.89b2960.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1r1j7izzxkqvcbk09mg7slqdjbbl9vjx-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6m1hmvj5pdxnq2bkgan0vwzs9kwm880v-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1l7i5pdiqg7crdz5spp7gkk0l2bcnfaz-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0ajzx0jdaiya8zx9wzmc51q1x88gl1v8-nixos-test-driver-plasma5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/iyjlg3bh7j94y1qax8ca5wxwva9jmshb-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/iyjlg3bh7j94y1qax8ca5wxwva9jmshb-vm-test-run-plasma5.drv' failed
```
