From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: add lz4 dependency
Date: Fri, 05 Oct 2018 17:29:03 +0000
Message-ID: <47922.c427440768@nixpkgs.nixlore.dev>
In-Reply-To: <47922@nixpkgs.nixlore.dev>
References: <47922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47922#issuecomment-427440768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47922&attempt_id=c12ea604-ac71-4ef7-9b39-06ec5e552d1e)

Attempted: tests.slurm

Partial log (click to expand)
```
cannot build derivation '/nix/store/a8acy94g21syixqarbfkzs89z25mh97r-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gjaxw9shadmpx57rlc7jg6awq6ryy6b8-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2kzfgj6ni4makqcc1cqsf8gvwij0g1yr-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c4iqgfd1rrh88q9lwd7wqqgpw8zpgx8i-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f1p3xdic0g56sk390lv451s6pvfk1sy2-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kxnm09bzbp4wxnnzdlw0g7y7fsnijc5i-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sxmjpfah3chmf7nm67ia252nakzv8rzh-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ykrpdx6dirdqymlfzdj9mf9p19kacz7x-nixos-test-driver-slurm.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mjp2iwz1rs9rkdr28ca143qzwyjxw9a5-vm-test-run-slurm.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mjp2iwz1rs9rkdr28ca143qzwyjxw9a5-vm-test-run-slurm.drv' failed
```
