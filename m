From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matrix-synapse: 0.27.2 -> 0.27.4
Date: Mon, 23 Apr 2018 05:03:29 +0000
Message-ID: <39285.c383454989@nixpkgs.nixlore.dev>
In-Reply-To: <39285@nixpkgs.nixlore.dev>
References: <39285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39285#issuecomment-383454989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39285&attempt_id=1a254628-57c9-4eb4-97a3-a2967c7f95c3)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
cannot build derivation '/nix/store/61rs7x62jrbrbj8kdfcc8pi790zsx8dd-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1y201pya0mn94m54b7xqq1z4km5w3g9m-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k4kjvzl53rkbbkmv5gjfxnhjs01982x6-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r0k0mlwm5bgskzsspry0pccx265sf7zn-nixos-system-server_postgres-18.09.git.747a16c.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2ff5jwd28vvj7g4hvxafm1cs8isv91s2-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n8hmd8bjpbxbp6akw3hd960q90ghd44b-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ip0g4023gl0pi7jahg89x2w5w9xssj3y-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rpny9v42bvmyg7291vib9qkh2c0pwcf3-nixos-test-driver-matrix-synapse.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i15k93yqiyadjzd2zafc9wz9dfyg8wih-vm-test-run-matrix-synapse.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/i15k93yqiyadjzd2zafc9wz9dfyg8wih-vm-test-run-matrix-synapse.drv' failed
```
