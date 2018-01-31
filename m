From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: added missing systemd controls
Date: Wed, 31 Jan 2018 16:55:00 +0000
Message-ID: <34331.r92999532@nixpkgs.nixlore.dev>
In-Reply-To: <34331@nixpkgs.nixlore.dev>
References: <34331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34331#pullrequestreview-92999532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34331)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/xrga9zij6k202vc0w7c05r5m0ga83y2l-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0xl99baq75h8qia3g3qbcnqfsa9xk9ns-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/2kndnc9qhblkxlamnr82c66p8nq3msrk-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/9yapbrbrpir6wi9m2ixxwjmfjksvx7bm-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/mbs84zwv9v96ibfra526jfqqvy2d25wa-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/nia8rwa6gajgizf6d0z51sj2840jn7qk-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/rgbgq7k1j0kg2f177gm5hsznzmgc24x0-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/7jqcizy5vjnfvd2jfyx9qnlmgr6arq1h-nixos-test-driver-openssh.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/2c7rsnr5djw8bw5wgyg6yrm15bpl5xx0-vm-test-run-openssh.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2c7rsnr5djw8bw5wgyg6yrm15bpl5xx0-vm-test-run-openssh.drv’ failed
```
