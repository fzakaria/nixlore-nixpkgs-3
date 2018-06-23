From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm4: unconditionally set triples, not just on musl.
Date: Sat, 23 Jun 2018 20:34:09 +0000
Message-ID: <42456.c399709085@nixpkgs.nixlore.dev>
In-Reply-To: <42456@nixpkgs.nixlore.dev>
References: <42456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42456#issuecomment-399709085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42456&attempt_id=0953d4c6-2c46-410c-bc7a-3d5a300f1883)

Attempted: tests.cc-wrapper-libcxx-4, tests.cc-wrapper-clang-4

Partial log (click to expand)
```
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-llvm-4.0.1.drv-0/llvm/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-llvm-4.0.1.drv-0/llvm/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/3kpdhxrwp51z0v0p7pkjy1q1sw8dghrq-llvm-4.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/289q198div0fy3z052pg7a9dwxr2p9ab-clang-4.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qm8g588yi1pzy5nd4caad8lg380wjy07-clang-manpages-4.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i2zmpbn1gsi47dhysfmkslyg8kahic02-clang-wrapper-4.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lrvx0qy6f4lrpm6zbisl8amfnh94v674-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xh5p84p4gaz09p3hzn1ak1rgg9b1mr68-cc-wrapper-test.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xh5p84p4gaz09p3hzn1ak1rgg9b1mr68-cc-wrapper-test.drv' failed
```
