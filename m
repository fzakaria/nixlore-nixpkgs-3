From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: 0.13.0.3 -> 0.13.0.4
Date: Tue, 13 Nov 2018 22:07:16 +0000
Message-ID: <50319.c438456568@nixpkgs.nixlore.dev>
In-Reply-To: <50319@nixpkgs.nixlore.dev>
References: <50319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50319#issuecomment-438456568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50319&attempt_id=9d8c2c63-e050-441b-b076-002239aef306)

Attempted: monero-gui

Partial log (click to expand)
```
make[3]: *** [Makefile.gn_run:336: run_ninja] Error 1
make[3]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[2]: *** [Makefile:80: sub-gn_run-pro-make_first] Error 2
make[2]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[1]: *** [Makefile:79: sub-core-make_first] Error 2
make[1]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/n2g2xds1a1gg2c6naizmh11wm7f51rag-qtwebengine-5.11.1.drv' failed with exit code 2
cannot build derivation '/nix/store/bh33wri7v7r50rw3ljv8im71v1qhhjlk-monero-gui-0.13.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bh33wri7v7r50rw3ljv8im71v1qhhjlk-monero-gui-0.13.0.3.drv' failed
```
