From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Tue, 26 Dec 2017 18:50:10 +0000
Message-ID: <31982.r85580771@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#pullrequestreview-85580771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
dyld: Library not loaded: /usr/lib/libresolv.9.dylib
  Referenced from: /nix/store/ifj40783ymkz6z1krkxncc5b3vd4xciv-rustc-bootstrap-1.21.0/bin/cargo
  Reason: no suitable image found.  Did find:
	/usr/lib/libresolv.9.dylib: file system sandbox blocked stat()
	/usr/lib/libresolv.9.dylib: file system sandbox blocked stat()
failed to run: /nix/store/ifj40783ymkz6z1krkxncc5b3vd4xciv-rustc-bootstrap-1.21.0/bin/cargo build --manifest-path /private/tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/bootstrap/Cargo.toml --frozen
Build completed unsuccessfully in 0:00:00
make: *** [Makefile:22: all] Error 1
builder for '/nix/store/v28jmfm6lzahm6plgm0kspllb6h2905m-rustc-1.22.1.drv' failed with exit code 2
error: build of '/nix/store/v28jmfm6lzahm6plgm0kspllb6h2905m-rustc-1.22.1.drv' failed
```
