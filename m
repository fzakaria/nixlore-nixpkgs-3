From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 1.3.0 -> 1.4.0
Date: Fri, 23 Nov 2018 23:27:52 +0000
Message-ID: <50970.c441329343@nixpkgs.nixlore.dev>
In-Reply-To: <50970@nixpkgs.nixlore.dev>
References: <50970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50970#issuecomment-441329343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50970&attempt_id=3b11ea6a-6049-422a-94c2-d9d80160df67)

Attempted: hyperfine

Partial log (click to expand)
```
   Vendoring winapi v0.2.8 (/private/tmp/nix-build-hyperfine-1.4.0-vendor.drv-0/source/cargo-home.QJC/registry/src/github.com-1ecc6299db9ec823/winapi-0.2.8) to /nix/store/w70dx235pxnz5kkbw94c5mpf8yva9bgb-hyperfine-1.4.0-vendor/winapi-0.2.8
   Vendoring winapi v0.3.6 (/private/tmp/nix-build-hyperfine-1.4.0-vendor.drv-0/source/cargo-home.QJC/registry/src/github.com-1ecc6299db9ec823/winapi-0.3.6) to /nix/store/w70dx235pxnz5kkbw94c5mpf8yva9bgb-hyperfine-1.4.0-vendor/winapi
   Vendoring winapi-build v0.1.1 (/private/tmp/nix-build-hyperfine-1.4.0-vendor.drv-0/source/cargo-home.QJC/registry/src/github.com-1ecc6299db9ec823/winapi-build-0.1.1) to /nix/store/w70dx235pxnz5kkbw94c5mpf8yva9bgb-hyperfine-1.4.0-vendor/winapi-build
   Vendoring winapi-i686-pc-windows-gnu v0.4.0 (/private/tmp/nix-build-hyperfine-1.4.0-vendor.drv-0/source/cargo-home.QJC/registry/src/github.com-1ecc6299db9ec823/winapi-i686-pc-windows-gnu-0.4.0) to /nix/store/w70dx235pxnz5kkbw94c5mpf8yva9bgb-hyperfine-1.4.0-vendor/winapi-i686-pc-windows-gnu
   Vendoring winapi-x86_64-pc-windows-gnu v0.4.0 (/private/tmp/nix-build-hyperfine-1.4.0-vendor.drv-0/source/cargo-home.QJC/registry/src/github.com-1ecc6299db9ec823/winapi-x86_64-pc-windows-gnu-0.4.0) to /nix/store/w70dx235pxnz5kkbw94c5mpf8yva9bgb-hyperfine-1.4.0-vendor/winapi-x86_64-pc-windows-gnu
To use vendored sources, add this to your .cargo/config for this project:

fixed-output derivation produced path '/nix/store/g80hpycr5clhrv3iqr8cbs8xax0z7m7p-hyperfine-1.4.0-vendor' with sha256 hash '1kyx1fhz8l5m8dhwd7j3hic86xx71216775m9bslmm2z4csl7r1s' instead of the expected hash '1rwh9kyrkk5jza4lx7sf1pln68ljwsv4ccyfvzcvc140y7ya8ps0'
cannot build derivation '/nix/store/b8q6h8135wy5ad2id6f244khdsvfsq3c-hyperfine-1.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b8q6h8135wy5ad2id6f244khdsvfsq3c-hyperfine-1.4.0.drv' failed
```
