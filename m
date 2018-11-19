From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen: replace with eigen3_3: 3.2.10 -> 3.3.5
Date: Mon, 19 Nov 2018 10:27:01 +0000
Message-ID: <50702.c439844605@nixpkgs.nixlore.dev>
In-Reply-To: <50702@nixpkgs.nixlore.dev>
References: <50702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50702#issuecomment-439844605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50702&attempt_id=5a01d0af-b1be-4e3d-adb8-9152e4bb576b)

Attempted: eigen

Partial log (click to expand)
```
-- Installing: /nix/store/506bv3sjc8khgyslcf80bkszan4pf54r-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBroadcasting.h
-- Installing: /nix/store/506bv3sjc8khgyslcf80bkszan4pf54r-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBase.h
-- Installing: /nix/store/506bv3sjc8khgyslcf80bkszan4pf54r-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorAssign.h
-- Installing: /nix/store/506bv3sjc8khgyslcf80bkszan4pf54r-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorArgMax.h
-- Installing: /nix/store/506bv3sjc8khgyslcf80bkszan4pf54r-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/Tensor.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/506bv3sjc8khgyslcf80bkszan4pf54r-eigen-3.3.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/506bv3sjc8khgyslcf80bkszan4pf54r-eigen-3.3.5
checking for references to /build in /nix/store/506bv3sjc8khgyslcf80bkszan4pf54r-eigen-3.3.5...
```
