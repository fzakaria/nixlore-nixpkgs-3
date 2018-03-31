From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: rename strlcat/strlcpy to avoid conflicts, patch to fix w/musl
Date: Sat, 31 Mar 2018 07:02:29 +0000
Message-ID: <38176.c377671865@nixpkgs.nixlore.dev>
In-Reply-To: <38176@nixpkgs.nixlore.dev>
References: <38176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38176#issuecomment-377671865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38176&attempt_id=e5617b36-4461-493c-848e-b717c647ab30)

Attempted: tests.sddm, tests.slim

Partial log (click to expand)
```
cannot build derivation '/nix/store/04j7yh5j0fxb8311g19dyph6lg3c5xdv-unit-display-manager.service.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/naav6zql3q7sc7bv091fqq5ashg18nmr-system-units.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/yjn0b8y8sivibysm71yhx58pwnmfqxcr-etc.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/a7cfkll0c81fmfh4s7awdahb6vl8pzwk-nixos-system-machine-18.09.git.fcf3ce3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/akprmvhs1rfilfazaljam9m6lgyiycm2-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q1lls2y4565j8jvdw0rhb8qxr696wn87-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hdf4ibiqgdghlb166asgd7nrb6bgcc0w-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wm30y90w40s3sp5k9b5js3ja3qs7dg4h-nixos-test-driver-slim.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wjjidl5fd5i7rxcn2sc9l4mpjkbzd9qy-vm-test-run-slim.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wjjidl5fd5i7rxcn2sc9l4mpjkbzd9qy-vm-test-run-slim.drv' failed
```
