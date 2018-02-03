From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-integration: Fix font style name bug with Qt >= 5.8
Date: Sat, 03 Feb 2018 03:07:30 +0000
Message-ID: <34526.c362772557@nixpkgs.nixlore.dev>
In-Reply-To: <34526@nixpkgs.nixlore.dev>
References: <34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34526#issuecomment-362772557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?attempt_id=abb76f65-0017-4dcd-bd86-72ddd9224906&key=nixos%2Fnixpkgs.34526)

Partial log (click to expand)
```
cannot build derivation '/nix/store/2fi499hyfgfmkixff23kg0yhydm85gyb-user-units.drv': 1 dependencies couldn't be built
building '/nix/store/jpqliw0h1m7mr4ni51aj2divffrgh3v3-sddm.conf.drv'...
cannot build derivation '/nix/store/g1j51fww66d7nx86s06220h7vk7rsqq5-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jv29iz8dmzj45yq1lbjvwv8iz51ysn0y-nixos-system-machine-18.03.git.96559f2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nnkyzx8crv4b1jwdimnlm44vdjhc2jc6-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hw5pcil5zl2v7sq585wikw2wdnmfgjbr-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/axif7a08l9y73wvgw6bh217p7fmb6nfp-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c188a5qmlv5rdk1kf7f2003vfv680iab-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yz8w60b86g8xwzki0qn7j1dx1v9x6pkc-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yz8w60b86g8xwzki0qn7j1dx1v9x6pkc-vm-test-run-plasma5.drv' failed
```
