From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: sign kernel modules; add security.enforceModuleSignature option
Date: Thu, 03 May 2018 15:37:31 +0000
Message-ID: <39286.c386338501@nixpkgs.nixlore.dev>
In-Reply-To: <39286@nixpkgs.nixlore.dev>
References: <39286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39286#issuecomment-386338501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39286&attempt_id=ee07112b-52dc-414e-8a69-eccd5ecaf033)

Attempted: tests.kernel-signed-modules

Partial log (click to expand)
```
cannot build derivation '/nix/store/ph7r772lqmvc3rv1bkf1rkfrv3kf9kaz-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ir5rprmi18iyn3pfs43dq22czhzxkzan-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1s57lyqdhx2y0r5ywslyxk1rvslxbsvk-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ahkhfl5nnavgmgs4kx11va9b9yxsc5ra-nixos-system-machine-18.09.git.6ee484b.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/70jmm0h4kvq2absw6qbsmj567d16vx32-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/92gfsb9m2xbfncnjdbwqs8wf8kyjv34s-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p1vd9q7iyax11fz206wl8mmwksrw0k38-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x6v35zcfcr18sbcfpzphz9pwc2mh219d-nixos-test-driver-kernel-signed-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/43wmkc09pq8j557m0my7v2nfyq2c3mjc-vm-test-run-kernel-signed-modules.drv': 1 dependencies couldn't be built
error: build of '/nix/store/43wmkc09pq8j557m0my7v2nfyq2c3mjc-vm-test-run-kernel-signed-modules.drv' failed
```
