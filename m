From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Temporary fix for issue #42755
Date: Tue, 10 Jul 2018 08:16:12 +0000
Message-ID: <43115.c403739292@nixpkgs.nixlore.dev>
In-Reply-To: <43115@nixpkgs.nixlore.dev>
References: <43115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43115#issuecomment-403739292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43115&attempt_id=7b9b7eca-c603-446d-afdf-db3478dbfcdd)

Attempted: tests.kernel-latest, tests.kernel-lts

Partial log (click to expand)
```
cannot build derivation '/nix/store/m0jwvvvqmwxw2a2ri1ql64kx4p86n18d-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ack07jl4yswdczcpskslm1xp9dp96va0-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1nsc0lf9nh0c30gj377m0j24rnp8vkz5-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/02pl44dx662pxx92bw2vpgsv8i8dnfr5-nixos-system-machine-18.09.git.71e76c8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mpfvfkbn63mc38blyidfh2y1ciihzdqk-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/13i5fhyq72ixm6pjp5dnrgf0c2r4vili-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6cinm9w1l4cj935i7qyxdkcgi9bxrqhw-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/42zgrndfbmsxy2r09dkmzhh18zkbrs3x-nixos-test-driver-kernel-latest.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xnfl2cixpq1g4wiqldi0f97x1qmps677-vm-test-run-kernel-latest.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w9why0bzcaghf82dl6xsb48134wd2d2d-vm-test-run-kernel-lts.drv', '/nix/store/xnfl2cixpq1g4wiqldi0f97x1qmps677-vm-test-run-kernel-latest.drv' failed
```
