From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/codimd: fix non-deterministic failure
Date: Sat, 22 Sep 2018 19:12:21 +0000
Message-ID: <47179.c423766638@nixpkgs.nixlore.dev>
In-Reply-To: <47179@nixpkgs.nixlore.dev>
References: <47179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47179#issuecomment-423766638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47179&attempt_id=45472a16-9802-4fcc-861d-bfd6b7ffb42a)

Attempted: tests.codimd

Partial log (click to expand)
```
cannot build derivation '/nix/store/a5ng3vinf75yv34gwd3h2j700ly46bls-nixos-system-codimdSqlite-19.03.git.e70c8e4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7zazl7rs4admp52gxa9p2si5bwbv4lkq-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z27r9rj06lx6vmcbym9algrwqvbvgik0-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j9zdj03vip97wj8pr8pfrszhzaagycdm-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zr208vjgadf5diq8a5lwblpxg965v8ha-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/37bbm7jr0m10sxqr4j4bqszcyq46x12c-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/waghl62xfrqh1sry1frs1vlkw5k4by26-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k2qsvvca6zdvk4qsi6hwh3aax4hbdv27-nixos-test-driver-codimd.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lq2h3x1s6ylalk64xrkl0l20aa3vqq84-vm-test-run-codimd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lq2h3x1s6ylalk64xrkl0l20aa3vqq84-vm-test-run-codimd.drv' failed
```
