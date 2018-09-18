From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.JuicyPixels: re-enable Haddock
Date: Tue, 18 Sep 2018 15:10:08 +0000
Message-ID: <46837.c422432980@nixpkgs.nixlore.dev>
In-Reply-To: <46837@nixpkgs.nixlore.dev>
References: <46837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46837#issuecomment-422432980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46837&attempt_id=c5626d15-d898-4883-b9bd-d856da8dbeca)

Attempted: haskellPackages.JuicyPixels

Partial log (click to expand)
```
checking whether we are using the GNU C compiler... yes
checking whether /nix/store/2gdwhdzhy4iwkp7fh8v6gy6nxj1zi9pv-clang-wrapper-5.0.2/bin/cc accepts -g... yes
checking for /nix/store/2gdwhdzhy4iwkp7fh8v6gy6nxj1zi9pv-clang-wrapper-5.0.2/bin/cc option to accept ISO C89... none needed
building of '/nix/store/46rw2p73p964nspa3w3hxl0h1wk72m51-ghc-8.4.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/rlnbmqlfsk22cgj3h9k8f9jz4rv1fg0y-hscolour-1.24.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lx9pm67d9yj4ir9sql2ya5bdpb3mlsj4-primitive-0.6.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7x4l5wqpdk2fv2n29q91zw0y59d7pc1n-zlib-0.6.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bwfskkw4cgzbj4jzywhcihmqam2nwn1z-vector-0.12.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ckgf3h7ib7s1yymnglyzkv4wmk1x879f-JuicyPixels-3.2.9.5.drv': 5 dependencies couldn't be built
error: build of '/nix/store/ckgf3h7ib7s1yymnglyzkv4wmk1x879f-JuicyPixels-3.2.9.5.drv' failed
```
