From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Mon, 19 Feb 2018 20:55:52 +0000
Message-ID: <35194.c366800701@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-366800701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35194&attempt_id=c545ecbb-b43d-4969-bfb0-01a898bb92a8)

Partial log (click to expand)
```
cannot build derivation '/nix/store/xb0w0r541gp7d9njmarhlwr3jqyxjvdx-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4xcr4yp65bhjvzrlyfk25pmw6bid86z9-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vj7v9rmh482l1kii1cq2c0bad8l276i9-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zy3cbf7d6c0rk9y9dzqyjijqwkh4mffr-nixos-system-one--18.03.git.921aea8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lfx7a99wns2gjrfa3zmf54kr2qnp7c4r-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zdkngdyspgks73q75ypk2vd0sa4kc0c0-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2z07yjxdyqma1szia69x41v07pmf4ira-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6jbyylz1lvk4c7447hcj1xl1zwaa8qz8-nixos-test-driver-rabbitmq.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sd1zcb7y65wxd7l8nqfxsp5r9j5amhs8-vm-test-run-rabbitmq.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sd1zcb7y65wxd7l8nqfxsp5r9j5amhs8-vm-test-run-rabbitmq.drv' failed
```
