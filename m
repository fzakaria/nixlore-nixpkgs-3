From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen: replace with eigen3_3: 3.2.10 -> 3.3.5
Date: Mon, 19 Nov 2018 11:08:22 +0000
Message-ID: <50702.c439856280@nixpkgs.nixlore.dev>
In-Reply-To: <50702@nixpkgs.nixlore.dev>
References: <50702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50702#issuecomment-439856280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50702&attempt_id=6523f42b-6daa-47f9-ac12-6a973c039fc9)

Attempted: eigen

Partial log (click to expand)
```
-- Installing: /nix/store/mx8v8ilx8rw4xiq6vjd48glndzxk325i-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBroadcasting.h
-- Installing: /nix/store/mx8v8ilx8rw4xiq6vjd48glndzxk325i-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBase.h
-- Installing: /nix/store/mx8v8ilx8rw4xiq6vjd48glndzxk325i-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorAssign.h
-- Installing: /nix/store/mx8v8ilx8rw4xiq6vjd48glndzxk325i-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorArgMax.h
-- Installing: /nix/store/mx8v8ilx8rw4xiq6vjd48glndzxk325i-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/Tensor.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mx8v8ilx8rw4xiq6vjd48glndzxk325i-eigen-3.3.5
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mx8v8ilx8rw4xiq6vjd48glndzxk325i-eigen-3.3.5
checking for references to /build/ in /nix/store/mx8v8ilx8rw4xiq6vjd48glndzxk325i-eigen-3.3.5...
```
