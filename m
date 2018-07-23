From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Mon, 23 Jul 2018 17:02:48 +0000
Message-ID: <43833.c407129562@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-407129562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43833&attempt_id=4946428f-c35e-493b-9757-2c2cf76a8994)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/09xpml9bai3vx1h6izmr3cgm7fba6bii-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/agq2f7idijd0bj6airc6119kbnxh4sih-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/9ki7pypmm2f4z1md0388v8s4x0nh8idc-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dyncpkc0nv3kxrin6dv86rb5kxgh0b2b-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5mic8iywwcpdnfxvvrlbyc188h5n606w-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dgjipz8r74xbwbfcnmlla6r1ldjs3qgy-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gnywqwh3pg0f7dgf03qvv8wcs8vfbcm6-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/v1maka74jnqn5l5lqqcyg9hai4q3vc4y-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/kvcw2wp4dlmfmhzfgvm9sjhvw97dazg7-stdenv-darwin.drv': 36 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kvcw2wp4dlmfmhzfgvm9sjhvw97dazg7-stdenv-darwin.drv' failed
```
