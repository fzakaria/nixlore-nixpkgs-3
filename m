From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.4 -> 8.6.5
Date: Wed, 08 Aug 2018 08:42:23 +0000
Message-ID: <44683.c411332633@nixpkgs.nixlore.dev>
In-Reply-To: <44683@nixpkgs.nixlore.dev>
References: <44683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44683#issuecomment-411332633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44683&attempt_id=ab9bd5db-b0ce-42df-8c4f-81313826b22f)

Attempted: vips

Partial log (click to expand)
```
note: Run with `RUST_BACKTRACE=1` for a backtrace.
failed to run: /build/rustc-1.27.0-src/build/bootstrap/debug/bootstrap build --jobs 96
Build completed unsuccessfully in 0:25:28
make: *** [Makefile:28: all] Error 1
builder for '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' failed with exit code 2
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vmkir0mpf92hc9gbxcgcnpc9zpglz56q-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/89djgi3jll74adn01v227vs9ks9kk1sq-vips-8.6.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/89djgi3jll74adn01v227vs9ks9kk1sq-vips-8.6.5.drv' failed
```
