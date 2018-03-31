From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos testing: significantly reduce deps needed for OCR tests
Date: Sat, 31 Mar 2018 10:20:49 +0000
Message-ID: <38181.c377682689@nixpkgs.nixlore.dev>
In-Reply-To: <38181@nixpkgs.nixlore.dev>
References: <38181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38181#issuecomment-377682689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38181&attempt_id=be903e4c-68f2-4d4e-a41d-b93025ab1b20)

Attempted: tests.slim, tests.sddm

Partial log (click to expand)
```
cannot build derivation '/nix/store/z2sp0rl96y75zgmcw636z948wrm4n8xp-unit-display-manager.service.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h65fg6971p82wpwn4arqdx96zms7m72l-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/87m7swmvpkvisj7xy6sdwa02r9p2bydd-etc.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5rdvzxjdm2z9x51nvsi8l9hr9alyri2a-nixos-system-machine-18.09.git.ddd10e0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pgl2x2wzblc3qbq0xcqmw7r0vm93nk21-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k8xc9jpyfpv7i1mdax182rgasgkl3im9-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hgq31g90gcqdsgg53mpp8kn9g96dir1w-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rg5pgyl4cn62jdl30cmws32ims33gmal-nixos-test-driver-slim.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kqf3djv1dlvsf596zgffhww31i9jfkbb-vm-test-run-slim.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kqf3djv1dlvsf596zgffhww31i9jfkbb-vm-test-run-slim.drv' failed
```
