From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.1.7 -> 0.1.9
Date: Tue, 20 Mar 2018 20:00:57 +0000
Message-ID: <37478.c374736789@nixpkgs.nixlore.dev>
In-Reply-To: <37478@nixpkgs.nixlore.dev>
References: <37478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37478#issuecomment-374736789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37478&attempt_id=6624f844-00c7-4f2b-bd9d-cddcecf4e940)

Attempted: libsForQt5.libopenshot

Partial log (click to expand)
```
   Compiling rustc_const_eval v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_eval)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cnczq0mh63h9si39h1901qbhprypzxpa-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wymc5i9k6wsfyk8rpv3d9wd9v5mc64gl-libopenshot-0.1.9.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wymc5i9k6wsfyk8rpv3d9wd9v5mc64gl-libopenshot-0.1.9.drv' failed
```
