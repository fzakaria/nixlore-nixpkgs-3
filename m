From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Fri, 13 Apr 2018 10:54:02 +0000
Message-ID: <33679.c381100059@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#issuecomment-381100059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33679&attempt_id=53bc2f47-d89e-49d4-87f5-b87471d10ab9)

Attempted: tests.deluge

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/k2p08d2i2rcydmvfi7qra57k2qzr1ipw-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1xqdbjn8rwkqs1mn7b4bdxqhi60ffaxh-nixos-vm.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/xhq5y8ksixpy59n76rg5gwxwshhanc2g-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/45k1ii7rinp5j56hr0kwdrvh5xrm1n8d-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/skc6w32m4dvzky98m6hh3z9jz8ks8hiv-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1vqqbqll2rrjc8z0ay9dchw776zr0iql-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/n2pziv7k0sm98w85w7b9hhxxgvx5z15h-nixos-test-driver-deluge.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/3w16yz8cqzy960cxc7y25j95s8cmargc-vm-test-run-deluge.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/3w16yz8cqzy960cxc7y25j95s8cmargc-vm-test-run-deluge.drv’ failed
```
