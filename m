From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 25 Aug 2018 20:44:18 +0000
Message-ID: <42807.c415995397@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-415995397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=4ad92524-b518-4229-9837-46242b245663)

Attempted: mxnet

Partial log (click to expand)
```
/build/incubator-mxnet/3rdparty/dmlc-core/include/dmlc/././optional.h:56:7: warning: '*((void*)&<anonymous> +28)' may be used uninitialized in this function [-Wmaybe-uninitialized]
/build/incubator-mxnet/3rdparty/dmlc-core/include/dmlc/././optional.h:56:7: warning: '*((void*)&<anonymous> +36)' may be used uninitialized in this function [-Wmaybe-uninitialized]
[ 90%] Building CXX object CMakeFiles/mxnet_static.dir/src/operator/tensor/ordering_op.cc.o
[ 91%] Building CXX object CMakeFiles/mxnet_static.dir/src/operator/tensor/sparse_retain.cc.o
[ 91%] Building CXX object CMakeFiles/mxnet_static.dir/src/operator/tensor/square_sum.cc.o
[ 91%] Building CXX object CMakeFiles/mxnet_static.dir/src/profiler/aggregate_stats.cc.o
[ 91%] Building CXX object CMakeFiles/mxnet_static.dir/src/profiler/profiler.cc.o
[ 91%] Building CXX object CMakeFiles/mxnet_static.dir/src/profiler/vtune.cc.o
building of '/nix/store/fbnm67d0q3ivzz3zsjspiw7wivgczsqv-mxnet-1.2.0.drv' timed out after 1800 seconds
error: build of '/nix/store/fbnm67d0q3ivzz3zsjspiw7wivgczsqv-mxnet-1.2.0.drv' failed
```
