From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen3_3: Fix darwin build
Date: Mon, 04 Jun 2018 14:40:02 +0000
Message-ID: <41450.c394378615@nixpkgs.nixlore.dev>
In-Reply-To: <41450@nixpkgs.nixlore.dev>
References: <41450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41450#issuecomment-394378615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41450&attempt_id=dcd1afa7-6730-42a6-ba5d-0a4cc60bcda0)

Attempted: eigen3_3

Partial log (click to expand)
```
-- Installing: /nix/store/swnhd64y7hf1jwmd51i4vcwqs5ikh9mj-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBroadcasting.h
-- Installing: /nix/store/swnhd64y7hf1jwmd51i4vcwqs5ikh9mj-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBase.h
-- Installing: /nix/store/swnhd64y7hf1jwmd51i4vcwqs5ikh9mj-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorAssign.h
-- Installing: /nix/store/swnhd64y7hf1jwmd51i4vcwqs5ikh9mj-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorArgMax.h
-- Installing: /nix/store/swnhd64y7hf1jwmd51i4vcwqs5ikh9mj-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/Tensor.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/swnhd64y7hf1jwmd51i4vcwqs5ikh9mj-eigen-3.3.4
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/swnhd64y7hf1jwmd51i4vcwqs5ikh9mj-eigen-3.3.4
checking for references to /build in /nix/store/swnhd64y7hf1jwmd51i4vcwqs5ikh9mj-eigen-3.3.4...
```
