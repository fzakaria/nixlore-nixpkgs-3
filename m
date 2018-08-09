From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cscope: 15.8b -> 15.9
Date: Thu, 09 Aug 2018 03:30:59 +0000
Message-ID: <44788.c411625445@nixpkgs.nixlore.dev>
In-Reply-To: <44788@nixpkgs.nixlore.dev>
References: <44788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44788#issuecomment-411625445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44788&attempt_id=ff756ce9-1bfc-4a00-8539-1b6f1a6cbc60)

Attempted: cscope

Partial log (click to expand)
```
[ 99%] Built target llvm-dwarfdump
[ 99%] Linking CXX executable ../../bin/llvm-nm
make[3]: Leaving directory '/build/rustc-1.27.0-src/build/aarch64-unknown-linux-gnu/llvm/build'
building of '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y3j81m2w0m8ziyz6c0an81icgrxfxh31-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wgf4xaqw2qi8c1knvbpwg55ags97y1y6-emacs-26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5kxd64mpx1igd3gw7r5z8zz31dzczwqz-cscope-15.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5kxd64mpx1igd3gw7r5z8zz31dzczwqz-cscope-15.9.drv' failed
```
