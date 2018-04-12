From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add user/group options, fix pidfile path
Date: Thu, 12 Apr 2018 06:03:10 +0000
Message-ID: <38820.c380688727@nixpkgs.nixlore.dev>
In-Reply-To: <38820@nixpkgs.nixlore.dev>
References: <38820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38820#issuecomment-380688727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38820&attempt_id=9fc74c28-260f-4a60-803c-5d87669f9fcb)

Attempted: tests.prosody

Partial log (click to expand)
```
building '/nix/store/wzd2arnq16jp33l7lbvvckgh7aahn6dp-system-units.drv'...
building '/nix/store/ipdc5nicy3p22gsd3w90h3x4nrg6w3wy-user-units.drv'...
cannot build derivation '/nix/store/0arjcl48hdh3rr07c9mxwzzjg89n2rp0-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/79hyj98whlr68vjjradzfzv41p8daiir-nixos-system-machine-18.09.git.6fffa53.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/vmj1xn1l7b741islzcg27sn1c3g0yh6w-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z5g4a260v69jh8l2907rqib59l8jz4pv-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/76ba55ra44rp9f0p0v06jpiy8cpfjd78-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h0c0jdgd1pax56z6as4in6a4qniv3h83-nixos-test-driver-prosody.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dc3wj6s4bxpz8xzaxd6zjy2pl7l1rvv7-vm-test-run-prosody.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dc3wj6s4bxpz8xzaxd6zjy2pl7l1rvv7-vm-test-run-prosody.drv' failed
```
