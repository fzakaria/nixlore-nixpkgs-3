From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 2.1.8 -> 2.1.9
Date: Thu, 26 Apr 2018 08:03:33 +0000
Message-ID: <39525.c384550522@nixpkgs.nixlore.dev>
In-Reply-To: <39525@nixpkgs.nixlore.dev>
References: <39525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39525#issuecomment-384550522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39525&attempt_id=030f3c9a-f7c1-4735-b2e1-db82e66ab4bc)

Attempted: tests.radicale

Partial log (click to expand)
```
cannot build derivation '/nix/store/lb8g5qyxqf92x5l811prhlg6f46wrfal-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7rzbmkxxpjvyds64knkvrfwszx4gsq6k-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lad1ky8dz1rczr0ys0p2vjh2bc7kdg40-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7sz9sfribziy5lr6c236q2c02w4ql8h0-nixos-system-radicale2-18.09.git.b6000ca.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/h7ic81y830pcbqyg0y3qkdygkg22fswd-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b2v1ifg4rjh8ncsj7wkixvkwq6v3n7xn-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3miapzy8zvabr6634i1bnz773sqpjg16-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/30fihnazsn0v8zcpji1wy5n2fiki7s36-nixos-test-driver-radicale.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/hb0rixxlhd92jzm7hz0wrz76c5475msr-vm-test-run-radicale.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hb0rixxlhd92jzm7hz0wrz76c5475msr-vm-test-run-radicale.drv' failed
```
