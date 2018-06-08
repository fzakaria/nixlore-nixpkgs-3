From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.6 -> 0.4.8
Date: Fri, 08 Jun 2018 17:44:01 +0000
Message-ID: <41094.c395835703@nixpkgs.nixlore.dev>
In-Reply-To: <41094@nixpkgs.nixlore.dev>
References: <41094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41094#issuecomment-395835703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41094&attempt_id=904c1ddf-ee8e-4036-a14d-593a4c1e20ca)

Attempted: xidlehook

Partial log (click to expand)
```
cannot build derivation '/nix/store/d3rwisc8c7v8014h4xb7fcgz8rbcqbfp-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/9sa8yv3xwz2sb2n27gpsilrixp3q9sp5-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/shby75cn3sfr3d0jjm00m1qcg1lq4gyk-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/1rq5aq6mm6lq4h4ks532xfgh02yk3gwn-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/9mj7md06x9xwy73nv7msk2l50np8yzzn-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/fws2aw2iw7r0fbsfjz5gy9nbck5m98ff-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/kss3l6r2xhbaa00jdwz0r09ggdcfkhf9-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/f1zj46fhzy7wa5myqv4axafp4hns1kcl-xidlehook-0.4.7-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yyasmqhmd362p417720bgmwj3m061yaj-xidlehook-0.4.7.drv': 3 dependencies couldn't be built
error: build of '/nix/store/yyasmqhmd362p417720bgmwj3m061yaj-xidlehook-0.4.7.drv' failed
```
