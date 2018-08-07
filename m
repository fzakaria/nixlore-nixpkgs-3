From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.plasma5: Make activationscript use absolute path to
Date: Tue, 07 Aug 2018 09:57:44 +0000
Message-ID: <44544.c411002917@nixpkgs.nixlore.dev>
In-Reply-To: <44544@nixpkgs.nixlore.dev>
References: <44544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44544#issuecomment-411002917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44544&attempt_id=eb4b0814-0103-40ab-b8fa-5d8d2add8ae3)

Attempted: tests.plasma5

Partial log (click to expand)
```
cannot build derivation '/nix/store/37sjk73dkj64y52rs5yv3jxwqrc6da6v-system-units.drv': 3 dependencies couldn't be built
Checking that all programs called by absolute paths in udev rules exist... OK
cannot build derivation '/nix/store/lshrzdjh6mr2dhyylhlf91cqqvmkr09p-etc.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/pfgar7xs2s8qy8wx1wyz396bx337saqb-nixos-system-machine-18.09.git.7d79b7d.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/38f54d77v4i9xdsxipv9i9fjym8vx6qb-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ky8djsnh115aykh4wza11917567ryk7l-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0x8vd2i884dia7jaa08ijwkg148jxzh5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/klgpclyfaifcfab12bjd8si350jh8cfx-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m750f9a6r08aj47912lb1xw25n07ss0a-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m750f9a6r08aj47912lb1xw25n07ss0a-vm-test-run-plasma5.drv' failed
```
