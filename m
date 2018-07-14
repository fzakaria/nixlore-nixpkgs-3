From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 12:55:12 +0000
Message-ID: <42807.c405022022@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405022022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=024b84a8-cfcb-44fd-a4ba-7e5a39a25059)

Attempted: python3.pkgs.mxnet

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.mxnet

Partial log (click to expand)
```
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/s7p3hkplihq7g4njaq1gn77id2bn2aqm-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/c20djyii5jdq1w4f1jpgdk9k3j4m8xqp-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/2klb24mcdlbfz5f7cqrxyqjdv1di77qn-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4afba7bxjfgq3kijgqp8w8ywi8hs0npv-mxnet-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ppm1imc0sck4hdkv70qygczb8ihmbhln-python3.6-mxnet-1.2.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ppm1imc0sck4hdkv70qygczb8ihmbhln-python3.6-mxnet-1.2.0.drv' failed
```
