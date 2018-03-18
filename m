From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen: 3.3.3 -> 3.3.4
Date: Sun, 18 Mar 2018 08:05:18 +0000
Message-ID: <37279.c373979911@nixpkgs.nixlore.dev>
In-Reply-To: <37279@nixpkgs.nixlore.dev>
References: <37279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37279#issuecomment-373979911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37279&attempt_id=a356bf69-8b2d-409b-b6a8-2863d4fc9e9f)

Attempted: eigen3_3

Partial log (click to expand)
```
-- Installing: /nix/store/qcqkcz4r3wqnvh5gvki5z0z6b0wf6ayg-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBroadcasting.h
-- Installing: /nix/store/qcqkcz4r3wqnvh5gvki5z0z6b0wf6ayg-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorBase.h
-- Installing: /nix/store/qcqkcz4r3wqnvh5gvki5z0z6b0wf6ayg-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorAssign.h
-- Installing: /nix/store/qcqkcz4r3wqnvh5gvki5z0z6b0wf6ayg-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/TensorArgMax.h
-- Installing: /nix/store/qcqkcz4r3wqnvh5gvki5z0z6b0wf6ayg-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/Tensor/Tensor.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qcqkcz4r3wqnvh5gvki5z0z6b0wf6ayg-eigen-3.3.4
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qcqkcz4r3wqnvh5gvki5z0z6b0wf6ayg-eigen-3.3.4
checking for references to /build in /nix/store/qcqkcz4r3wqnvh5gvki5z0z6b0wf6ayg-eigen-3.3.4...
```
