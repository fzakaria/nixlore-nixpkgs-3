From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make isELF more precise
Date: Sun, 23 Sep 2018 23:44:26 +0000
Message-ID: <47249.c423856831@nixpkgs.nixlore.dev>
In-Reply-To: <47249@nixpkgs.nixlore.dev>
References: <47249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47249#issuecomment-423856831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47249&attempt_id=833ed7ed-cfb3-4430-94ca-36ad5d9210ac)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/ddp9l8k09qafcn48f49phzj7lidkk4jv-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7imsadizzan9lxx1yqkdf9pab5r02mcj-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pvpax20wyhni0f7rdzilfc1f90hi8b4w-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ar8qacllap14xyf0j3n9y2c3r31i0i6j-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/793aqkdqvylf32fan4dgksmcyc3i1fdf-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/34j45a5pais1bjd33j93swj6hqbllvyx-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/z48kvng71xhvk6bwm5s739k3rnij17l8-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/i3k1a4sccmzbfns5wlgharpbhpkdbsh5-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wycidl4ijw6bzmh9xpdhb3a5m971p8g2-stdenv-linux.drv': 23 dependencies couldn't be built
error: build of '/nix/store/wycidl4ijw6bzmh9xpdhb3a5m971p8g2-stdenv-linux.drv' failed
```
