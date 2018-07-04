From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.0 -> 5.13.2
Date: Wed, 04 Jul 2018 17:41:50 +0000
Message-ID: <42768.c402532989@nixpkgs.nixlore.dev>
In-Reply-To: <42768@nixpkgs.nixlore.dev>
References: <42768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42768#issuecomment-402532989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42768&attempt_id=615624d2-ab97-4930-9b77-e47c49f143a7)

Attempted: tests.plasma5

Partial log (click to expand)
```
building '/nix/store/xjvdc307a2fy747g5gsada81a0h2kah8-xserver-wrapper.drv'...
cannot build derivation '/nix/store/rdrd8aclpnsxdv6ik7yj7kzgdkn3vlgy-sddm.conf.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2sddc8g5mk07nxh4x2k5cna9yp9xdzm6-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/qp7klnkqgrjbhq25hqk8akphjcim4qby-nixos-system-machine-18.09.git.bfb06a2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/l3n11dqq4qc5w3qgl74x27hpc2pczzjd-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ijcz57b6140j6x4xgrq0f0v718c2f6n4-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v852q6hhha7ksylqg3xsjv4pfyash0ci-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/skq22gnf4qrwi2i2s9ri4vnx9kyrdv0p-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vp2hxjlmbw752hvfydx9yw9a8lj8iqh9-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vp2hxjlmbw752hvfydx9yw9a8lj8iqh9-vm-test-run-plasma5.drv' failed
```
