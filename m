From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-integration: Fix font style name bug with Qt >= 5.8
Date: Sat, 03 Feb 2018 03:07:19 +0000
Message-ID: <34526.c362772536@nixpkgs.nixlore.dev>
In-Reply-To: <34526@nixpkgs.nixlore.dev>
References: <34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34526#issuecomment-362772536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?attempt_id=c53bceb5-b595-4e24-b02c-c1d803c00471&key=nixos%2Fnixpkgs.34526)

Partial log (click to expand)
```
building path(s) ‘/nix/store/z3nim83965cpap3j4xlp0znqmq6jkgmi-desktops’
building path(s) ‘/nix/store/40gwn8qjklck15y54czrz3w62a62056w-sddm.conf’
cannot build derivation ‘/nix/store/3g32mcj8k13923zw5nfbg6jwafnxxd76-etc.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/nf5dxks8xy69djmx4hmb76ymzc501g8r-nixos-system-machine-18.03.git.7b6618b.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/mmcln1539xm2mkwzry6yfac00911nqrn-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/43yi0cy9arvyyxqsbkfwc4dycv8dsrh8-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/yb99ggwy8wiqc2s9hhv73rh9mcj76b88-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/zlqy87fda5bmgq68cmhpqkyh1y9m7mcg-nixos-test-driver-plasma5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/yzcjln4df0glx0byj7vm916is71c66w3-vm-test-run-plasma5.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/yzcjln4df0glx0byj7vm916is71c66w3-vm-test-run-plasma5.drv’ failed
```
