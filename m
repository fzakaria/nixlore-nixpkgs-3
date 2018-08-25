From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 25 Aug 2018 21:02:43 +0000
Message-ID: <42807.c415996351@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-415996351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=ace81985-9964-40be-afc3-c2411b7a4e9a)

Attempted: python2.pkgs.mxnet, python3.pkgs.mxnet

Partial log (click to expand)
```
[ 32%] Building CXX object CMakeFiles/mxnet_static.dir/src/operator/tensor/elemwise_binary_op.cc.o
[ 32%] Building CXX object CMakeFiles/mxnet_static.dir/src/operator/tensor/elemwise_binary_op_basic.cc.o
[ 33%] Building CXX object CMakeFiles/mxnet_static.dir/src/operator/tensor/elemwise_binary_op_extended.cc.o
[ 33%] Building CXX object CMakeFiles/mxnet_static.dir/src/operator/tensor/elemwise_binary_op_logic.cc.o
[ 33%] Building CXX object CMakeFiles/mxnet_static.dir/src/operator/tensor/elemwise_binary_scalar_op_basic.cc.o
[ 33%] Building CXX object CMakeFiles/mxnet_static.dir/src/operator/tensor/elemwise_binary_scalar_op_extended.cc.o
building of '/nix/store/fbnm67d0q3ivzz3zsjspiw7wivgczsqv-mxnet-1.2.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/7cb0736icrjmsrh1m94g5q44fgnfydi8-python2.7-mxnet-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5ww6ddajb9n6dygqs5wyjm7cbyhs147y-python3.6-mxnet-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5ww6ddajb9n6dygqs5wyjm7cbyhs147y-python3.6-mxnet-1.2.0.drv', '/nix/store/7cb0736icrjmsrh1m94g5q44fgnfydi8-python2.7-mxnet-1.2.0.drv' failed
```
