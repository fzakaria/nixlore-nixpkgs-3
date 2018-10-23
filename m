From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen3_3: 3.3.4 -> 3.3.5
Date: Tue, 23 Oct 2018 18:43:09 +0000
Message-ID: <48908.c432370787@nixpkgs.nixlore.dev>
In-Reply-To: <48908@nixpkgs.nixlore.dev>
References: <48908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48908#issuecomment-432370787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48908&attempt_id=b69bda09-71d7-4463-9ab9-7373e5c35afa)

Attempted: eigen3_3

Partial log (click to expand)
```
-- Installing: /nix/store/bgpxj3ryfdss1ls92h51j0qjn1zhsaxk-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBroadcasting.h
-- Installing: /nix/store/bgpxj3ryfdss1ls92h51j0qjn1zhsaxk-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBase.h
-- Installing: /nix/store/bgpxj3ryfdss1ls92h51j0qjn1zhsaxk-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorAssign.h
-- Installing: /nix/store/bgpxj3ryfdss1ls92h51j0qjn1zhsaxk-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorArgMax.h
-- Installing: /nix/store/bgpxj3ryfdss1ls92h51j0qjn1zhsaxk-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/Tensor.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bgpxj3ryfdss1ls92h51j0qjn1zhsaxk-eigen-3.3.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bgpxj3ryfdss1ls92h51j0qjn1zhsaxk-eigen-3.3.5
checking for references to /build in /nix/store/bgpxj3ryfdss1ls92h51j0qjn1zhsaxk-eigen-3.3.5...
```
