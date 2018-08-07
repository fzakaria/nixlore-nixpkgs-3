From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] set initialHashedPassword in installation-device.nix
Date: Tue, 07 Aug 2018 11:34:53 +0000
Message-ID: <44570.c411026142@nixpkgs.nixlore.dev>
In-Reply-To: <44570@nixpkgs.nixlore.dev>
References: <44570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44570#issuecomment-411026142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44570&attempt_id=4fd68420-7e22-4ecd-9fd2-1eff9a7a11bc)

Attempted: tests.installer.simple

Partial log (click to expand)
```
cannot build derivation '/nix/store/lckbzb7a0cwf2yqfs0b03y9gqak8f46a-etc.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nqrwfgkbc597r3w8xdl0cpcxg35wzjfr-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x3fwczn9l8hbgpyzvr0876n3m59n8xyq-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wi8l1nkhmhp9ppd3n9lb16hd3d23aidc-nixos-system-machine-18.09.git.dd14c32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xsjcaxi72s1yzfvv4x1780w1zasxwdm8-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4jgxbwn2fjw3z3awjma7431dh04h8fbx-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1smniyyb8mvq622l0sglf866js04jzkx-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wswyg2dzgjyh7wcsgv9lyqbfcvxqrnkw-nixos-test-driver-installer-simple.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ghp8qgph4cbriq5l3cm98d5wwbzjs7n4-vm-test-run-installer-simple.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ghp8qgph4cbriq5l3cm98d5wwbzjs7n4-vm-test-run-installer-simple.drv' failed
```
