From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.2
Date: Fri, 30 Nov 2018 13:05:18 +0000
Message-ID: <51252.c443197840@nixpkgs.nixlore.dev>
In-Reply-To: <51252@nixpkgs.nixlore.dev>
References: <51252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51252#issuecomment-443197840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51252&attempt_id=7d31811e-686c-41f0-bad0-1133619561e3)

Attempted: nixosTests.firewall

Partial log (click to expand)
```
cannot build derivation '/nix/store/jhfns0kfv7nn6xs3zldsansidw0s392m-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2m7566zvym0qrc31jwaj65c567mid8ys-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4bb55fpbn0c4vy920wp081qg3n7nxzk0-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8y31ir7q1rf4n88y93dxsa1fp66lx3fg-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/46k1zr6sb1fa5pzimfr9bga7ybc61xva-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9nzgxqgxjvp04xysn8za0myiq0gd246n-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p0dd8ak43shw62h1d2qfd2yiawsrl4xd-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rv39qdbglvkjaffmsyxybmil2fn86lfs-nixos-test-driver-firewall.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4azjz743r0hq9a8wy68bxp3zhch496s6-vm-test-run-firewall.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4azjz743r0hq9a8wy68bxp3zhch496s6-vm-test-run-firewall.drv' failed
```
