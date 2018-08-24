From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/matrix-synapse: fix test
Date: Fri, 24 Aug 2018 18:23:11 +0000
Message-ID: <45596.c415842270@nixpkgs.nixlore.dev>
In-Reply-To: <45596@nixpkgs.nixlore.dev>
References: <45596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45596#issuecomment-415842270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45596&attempt_id=497ad8d2-3c07-4ac0-8805-38ad7f37c2f8)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
cannot build derivation '/nix/store/x49xywv7rbvis4zchqnidwmm4z8082nl-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1cnq1d170fds9v9a8vrwdhgpx4wm7v6j-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vzfwnhhzj5xqf7vy3mb667sj3fm9kkni-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6a1rngzmnh3h0b2rj795wjlhms47i9mv-nixos-system-serversqlite-18.09.git.3535dda.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0sximz453m725kbm0a8nsnwvmh0brjka-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ynhjiglix7li3pp3nnw3222wwsw0dz3s-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pglcwssvywn0r0njp6lvsihhqp7akj6g-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cx5k319zl6w5nn8cblyhgbd8hs0y792c-nixos-test-driver-matrix-synapse.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6mxcc12rmjzvlbxxyl8a4hlrw58bvwm8-vm-test-run-matrix-synapse.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6mxcc12rmjzvlbxxyl8a4hlrw58bvwm8-vm-test-run-matrix-synapse.drv' failed
```
