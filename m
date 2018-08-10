From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.2 -> 5.13.4
Date: Fri, 10 Aug 2018 02:05:56 +0000
Message-ID: <44643.c411953334@nixpkgs.nixlore.dev>
In-Reply-To: <44643@nixpkgs.nixlore.dev>
References: <44643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44643#issuecomment-411953334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44643&attempt_id=19f4b5a1-ee85-41ae-98db-8b323bba1132)

Attempted: tests.plasma5

Partial log (click to expand)
```
cannot build derivation '/nix/store/8y9bdw2r335qr6r5g9rnjxqiycryah7k-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/agpfvzc15pk45iifgxrzd1gfhsmbq8hg-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iikpp3w2js5wh8qp2210svgmcbqb1wfi-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/gm8wpibr616f9zjn955pn30n3s08nl55-nixos-system-machine-18.09.git.a6e68cf.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ss6cpgx0nfkjvqp459skq2izhifscvf7-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gi7n17d6vf5ii28mghixajfq41ddc41q-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4zsx505yd1xjvvyivig8ps980sjxi8z2-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i1md6iydi51r0p8zhvbzaz38rrvg3xi2-nixos-test-driver-plasma5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2p8k0bg882580041p48l0xila4pk1vxg-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2p8k0bg882580041p48l0xila4pk1vxg-vm-test-run-plasma5.drv' failed
```
