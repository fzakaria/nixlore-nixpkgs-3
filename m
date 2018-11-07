From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura-pdf-mupdf: 0.3.3 -> 0.3.4
Date: Wed, 07 Nov 2018 10:01:54 +0000
Message-ID: <49823.c436570412@nixpkgs.nixlore.dev>
In-Reply-To: <49823@nixpkgs.nixlore.dev>
References: <49823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49823#issuecomment-436570412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49823&attempt_id=0b331d2b-a460-40c4-815d-1161aa66afef)

Attempted: zathura

Partial log (click to expand)
```
failed to run: /build/rustc-1.30.0-src/build/bootstrap/debug/bootstrap build --jobs 64
Build completed unsuccessfully in 0:17:46
make: *** [Makefile:28: all] Error 1
builder for '/nix/store/8s0hyyww0yilnvkq7n8xgpbmg7x43x04-rustc-1.30.0.drv' failed with exit code 2
cannot build derivation '/nix/store/2dljjg4a97rjvmiaj4bv34g92gzya3zf-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n0wz0d2if77aj1cy0h2wv37cnzqqj38q-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jv4na1yywkpx41yz73v3hqn1k48xbxs8-djvulibre-3.5.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vqrwfg0bmrzbv1gy6n0h14ri46ljyq1q-zathura-djvu-0.2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v69y5j3skica2lha7s4cskp1pcwblqpa-zathura-with-plugins-0.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/v69y5j3skica2lha7s4cskp1pcwblqpa-zathura-with-plugins-0.4.1.drv' failed
```
