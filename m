From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.tests.keymap.*: increase timeouts
Date: Sat, 25 Nov 2017 13:31:50 +0000
Message-ID: <32020.r79003027@nixpkgs.nixlore.dev>
In-Reply-To: <32020@nixpkgs.nixlore.dev>
References: <32020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32020#pullrequestreview-79003027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
cannot build derivation ‘/nix/store/f0bvvn7hrrkxvsqb1kzq4jpqhzf9v8w1-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mib6ppwhq6k7nbmmkidqkd9n349x71jx-stage-1-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/70varmwpcpc9ylkcrzyjhc9yz9sci743-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c74w4qhpbidn7q8ay4lhwaw8kvsjy4dj-nixos-system-machine-18.03.git.17e66aa.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/l45lllbvwg1n2nhwx0x058m71g33cnf6-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c97gh72siclhkp3i2v5fwiqsnkppf8hj-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/asav3qi2qjjnh4b724dpm20hl9wx7nyj-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/ssm0b0ww1y6q2bgyhaph39pv0kd6iz2l-nixos-test-driver-keymap-azerty.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3bsglhf1jsj30bls2yn4msd75hbxrbhg-vm-test-run-keymap-azerty.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/3bsglhf1jsj30bls2yn4msd75hbxrbhg-vm-test-run-keymap-azerty.drv’ failed
```
