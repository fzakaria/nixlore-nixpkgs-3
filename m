From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.26.0 -> 0.26.1
Date: Sat, 17 Mar 2018 11:47:31 +0000
Message-ID: <37159.c373914079@nixpkgs.nixlore.dev>
In-Reply-To: <37159@nixpkgs.nixlore.dev>
References: <37159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37159#issuecomment-373914079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37159&attempt_id=b8b359e3-8433-4de9-8abb-f431a492e467)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
cannot build derivation '/nix/store/fk9zklql34250fbl1q9nxhxyjkhpwvq8-nixos-system-server_sqlite-18.09.git.7718c51.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0gppisj1w6459x4a6qyhimif6qfkk8qk-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6w1grd7zj6fxnrwhfbdxavr54xcz6jv1-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/05bx2mvfsciv4gf3zc22nns9jj0i5aw1-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dqhyvvbbq44rw48s1y1xhavjqkg5phpd-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2z8rsdmhhkv9iqjn7krbhgi80cxwki3w-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gmq9sxh63m9rivdvdhk7sp43vxygjlrk-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c8q0fhpxpc5hn9gf4vkd6rrdkjwbmjvq-nixos-test-driver-matrix-synapse.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5smwzzxnfd9pp40299bm6d3p6zb6909q-vm-test-run-matrix-synapse.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5smwzzxnfd9pp40299bm6d3p6zb6909q-vm-test-run-matrix-synapse.drv' failed
```
