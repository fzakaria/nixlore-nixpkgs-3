From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-applications: 17.12.2 -> 17.12.3
Date: Sun, 18 Mar 2018 00:46:57 +0000
Message-ID: <36869.c373963944@nixpkgs.nixlore.dev>
In-Reply-To: <36869@nixpkgs.nixlore.dev>
References: <36869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36869#issuecomment-373963944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36869&attempt_id=44fd1355-284f-4177-b54f-9401c4f85305)

Attempted: tests.plasma5

Partial log (click to expand)
```
cannot build derivation '/nix/store/73x7hc8811cn55sbwjbgd64kg3j28sqs-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dr7yp28bl2nwc0wnnzzysgzgsxkmly4i-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d510yjsb2lf03g5p9dnclh3vc1ml40q6-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/s2r7kv6skfpnkhhnk2d4sf0gbm9kbvl0-nixos-system-machine-18.09.git.f4339d2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/a8sby556jw7849ggind790g3h1l1ya8j-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n2sy2j84a07gqfyh2gvyf1h5wdkkn5ly-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/flbph4lj3rv7lfz9mdgzmb67pfx73001-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i3z9ccanqg6wakwybjbxygvx5c0yzh24-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mgvccy961ahlvym8jqbvi1swdgxz76zv-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mgvccy961ahlvym8jqbvi1swdgxz76zv-vm-test-run-plasma5.drv' failed
```
