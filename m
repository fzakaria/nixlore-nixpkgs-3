From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Automatic DNSSEC signatures & key schedule for nsd
Date: Sat, 21 Apr 2018 20:31:34 +0000
Message-ID: <31724.c383327551@nixpkgs.nixlore.dev>
In-Reply-To: <31724@nixpkgs.nixlore.dev>
References: <31724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31724#issuecomment-383327551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31724&attempt_id=4dee5e7f-a412-4931-9150-e3d059ffba75)

Attempted: tests.nsd

Partial log (click to expand)
```
cannot build derivation '/nix/store/fdrvsh2iqk80dbpkvwnrs0hrkxwvqhvy-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/47aiv7s17j7cw67j4srvm4w29qvy87lb-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4slicr6fl8frvg9yziv55xz3pmxjh0vp-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/959zsdfg2hndvx48asb7v8dchs5ww9gw-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/94k8icrpq49abd574n6n27a1capgc1vz-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/s0y81zip47v1a8g5nx4jaii4d4c08q0r-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sl33ac3sz8kvswsdvb8a9wkmr9vd692c-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/da9y42ssbvrp4ivrsacw5mj3glg36bx9-nixos-test-driver-nsd.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/z31kmkknmfbf91hqbhfwf5q41y8l3x0d-vm-test-run-nsd.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/z31kmkknmfbf91hqbhfwf5q41y8l3x0d-vm-test-run-nsd.drv' failed
```
