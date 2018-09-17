From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 04:49:54 +0000
Message-ID: <46769.c421889860@nixpkgs.nixlore.dev>
In-Reply-To: <46769@nixpkgs.nixlore.dev>
References: <46769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769#issuecomment-421889860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46769&attempt_id=71152fb9-ae0f-438d-bc53-65b96039616c)

Attempted: tests.installer.grub1

Partial log (click to expand)
```
100   812  100   812    0     0   6710      0 --:--:-- --:--:-- --:--:--  6655
fixed-output derivation produced path '/nix/store/cabx5xfy38637mgfyx7z7nyws522hb48-xfs_freeze.patch' with sha256 hash '0rvdy6w2yz1mkxka8kllkvwlhckf7ayx30lscy6wqi2vpm66j7gf' instead of the expected hash '1wqgj8ar4x4zwa37bj4a7kldiz5v92msigy3cv879nnk6sz4rmhg'
cannot build derivation '/nix/store/a2yhyv4k5px39xhi97sgrkgi51z45azw-grub-0.97-73.drv': 28 dependencies couldn't be built
cannot build derivation '/nix/store/vzhnqxa8br02193vin95vhz5bybzazwf-nixos-system-machine-19.03.git.3b07540.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pyszph0bw9g4qkdl918hbi6ly0hwdhci-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lask30i91gswfbra8gc9h4s134r2a5j1-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m9klif2f5minjjyb4z3d5p33vc7mj2r8-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xrccydhknhvpic27ww82863dp8dq6hmx-nixos-test-driver-installer-grub1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/clpb7li3hpdibjvkdz73npwjp72nz41h-vm-test-run-installer-grub1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/clpb7li3hpdibjvkdz73npwjp72nz41h-vm-test-run-installer-grub1.drv' failed
```
