From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Add makeWrapper to dependencies and nativeBuildInputs
Date: Fri, 23 Mar 2018 07:08:26 +0000
Message-ID: <37597.c375563789@nixpkgs.nixlore.dev>
In-Reply-To: <37597@nixpkgs.nixlore.dev>
References: <37597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37597#issuecomment-375563789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37597&attempt_id=d5c70a77-406d-40b1-8d66-ccba46b7770e)

Attempted: tests.ceph

Partial log (click to expand)
```
cannot build derivation '/nix/store/c40njizl8g98d0n2mkx7rf0jdbhixr3h-system-units.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/r9cpi7ilyyr5zy6zw8h77xw0jn16dz50-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m29nr8n2g2kan6bxg8275ygjqpz0is2k-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/phnlm97rjnbb6acqpz27q1y8qh69m2qn-nixos-system-aio-18.09.git.d6a08b2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rq4vvcchywks2syk10cavdgczdw2i0f3-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/da9yadq81ydna7yg6kj3mmv17yx4q47m-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z1z511hxd96hmajjidhzv90j39ml2hfb-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zv5b52k2hk90p8h3mipr1qkqpv6nl8mx-nixos-test-driver-All-in-one-basic-ceph-cluster.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sjdvv5i5blxnywlsrrhz16h7ldk2n0jc-vm-test-run-All-in-one-basic-ceph-cluster.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sjdvv5i5blxnywlsrrhz16h7ldk2n0jc-vm-test-run-All-in-one-basic-ceph-cluster.drv' failed
```
