From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Thu, 10 May 2018 19:21:10 +0000
Message-ID: <33371.c388157683@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-388157683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33371&attempt_id=3d6115c4-e3af-4956-ad7e-8881a120b965)

Attempted: tests.flatpak

Partial log (click to expand)
```
cannot build derivation '/nix/store/pi95nxcv64g74pyvycgjqlrfv2m4g8xi-unit-display-manager.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fmi8qjqxkw8lr2ki2ppqfgrshvzjrrdb-system-units.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1dwyihs29cyz126wl8lkh876jmb5bmp1-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/q5x6vs6i26ajyj63xlsq08wrzhp3xycy-nixos-system-machine-18.09.git.07fac8b.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/s65w2dzxs5cvfzaxhlsj0jarq9a9nrj0-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hnnkcinmy7bfbmh29d89c7xnn2gjsfha-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n3d3bhj69dhf5bplfkb8v4qhpn5q7ppj-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2ciizvshbb0k69pb6g2sg2bs64f8p16g-nixos-test-driver-flatpak.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yq2bihpy1s1bw2y97agm77glb5m77aya-vm-test-run-flatpak.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/yq2bihpy1s1bw2y97agm77glb5m77aya-vm-test-run-flatpak.drv' failed
```
