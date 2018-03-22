From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Add makeWrapper to dependencies and nativeBuildInputs
Date: Thu, 22 Mar 2018 13:45:34 +0000
Message-ID: <37597.c375311084@nixpkgs.nixlore.dev>
In-Reply-To: <37597@nixpkgs.nixlore.dev>
References: <37597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37597#issuecomment-375311084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37597&attempt_id=89a17e89-bec8-4d6c-b3e0-7f600626ea07)

Attempted: tests.ceph

Partial log (click to expand)
```
cannot build derivation '/nix/store/s9z7alj8wxn37aipp82pbz060s1p22b7-system-units.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/6snhkbqnrlxs9x3391gmlxv181w5jyq3-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x9bm00jd5kwfkgwyrclhxmxvgv3snr3j-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/s6x3w4y6mhw5q2a3mvs3cqd5pn4n3p28-nixos-system-aio-18.09.git.94b980a.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lq266nxk7jlps77wijwz41ml13b2kw3n-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6xg2w874wmw69xn4kfsvgl6wr924h3nh-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3wjslcjizms8rks9h4hpq366aqpy0kd5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qlmwl2a2mzbmhlv3dh50rgdxqmmysqj3-nixos-test-driver-All-in-one-basic-ceph-cluster.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kd73iqbyzh1hv9ani8zmf9wmi82bak0z-vm-test-run-All-in-one-basic-ceph-cluster.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kd73iqbyzh1hv9ani8zmf9wmi82bak0z-vm-test-run-All-in-one-basic-ceph-cluster.drv' failed
```
