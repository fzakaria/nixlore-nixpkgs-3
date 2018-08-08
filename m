From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 0.11 -> 0.99
Date: Wed, 08 Aug 2018 09:19:08 +0000
Message-ID: <44663.c411342659@nixpkgs.nixlore.dev>
In-Reply-To: <44663@nixpkgs.nixlore.dev>
References: <44663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44663#issuecomment-411342659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44663&attempt_id=3556ca22-6a57-4960-94c7-2a3ea73b34e6)

Attempted: tests.xdg-desktop-portal

Partial log (click to expand)
```
building '/nix/store/07jzpq87923aqx40w6sjlkcfc6wnyny2-system-units.drv'...
cannot build derivation '/nix/store/6cngp5wkhwz589dri4b0695wn301y5xy-etc.drv': 1 dependencies couldn't be built
building '/nix/store/avbxwsqh44qvc1sxzwx6q0h7nwi047vy-users-groups.json.drv'...
cannot build derivation '/nix/store/hvwsk2x9cw6x12c5pnqycwq4fm0h0krb-nixos-system-machine-18.09.git.5dbef12.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/svjlirqliv1f0fww0jjabllplalk9qsq-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bgyqgicx8kg2n7lic2l49kgln6d7rpcv-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/iw2gs9b8g49gihcxiimas8bcxdl2dav0-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rggr4ganihy96vjbh167plyc4pccpj6j-nixos-test-driver-xdg-desktop-portal.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zz9k1lgwqx5a073lq9vgkycm6hxnwiy4-vm-test-run-xdg-desktop-portal.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zz9k1lgwqx5a073lq9vgkycm6hxnwiy4-vm-test-run-xdg-desktop-portal.drv' failed
```
