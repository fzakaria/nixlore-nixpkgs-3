From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen3_3: fix EIGEN3_INCLUDE_DIR location
Date: Sun, 18 Nov 2018 21:27:46 +0000
Message-ID: <50628.c439727281@nixpkgs.nixlore.dev>
In-Reply-To: <50628@nixpkgs.nixlore.dev>
References: <50628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50628#issuecomment-439727281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50628&attempt_id=ff03574a-40dd-452c-8a22-f77f8c356095)

Attempted: eigen3_3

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
