From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.0 -> 5.13.2
Date: Fri, 06 Jul 2018 04:07:39 +0000
Message-ID: <42768.c402919866@nixpkgs.nixlore.dev>
In-Reply-To: <42768@nixpkgs.nixlore.dev>
References: <42768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42768#issuecomment-402919866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42768&attempt_id=562e6886-4a03-44db-8c8a-c9809b15ca13)

Attempted: tests.plasma5

Partial log (click to expand)
```
cannot build derivation '/nix/store/wy0ap59rplhsil7f1lxcg0jbn60xi39a-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/shrbjxha8nd7a6s32dx4snzxbabg1c83-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bqazhlsp5904gck5qkvsbld0fnzcdia4-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gc880wvj8n907q8cmpk039lk8w1m7rwy-nixos-system-machine-18.09.git.fa2c510.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bx4jiwbi4bjrhb5mc5mv2zligahccz5x-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sbxk57lckfyycdpwrbhrqvnh6w2z2f4i-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/34f9nppd0kj9q9pbxdnvamcp5j3igr5h-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/55ffdkvzvmzck5ddaphn78qfi8nqhx2b-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7y0dfwjixnqkvn84x1ly650lk86z12j9-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7y0dfwjixnqkvn84x1ly650lk86z12j9-vm-test-run-plasma5.drv' failed
```
