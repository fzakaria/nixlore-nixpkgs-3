From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen3_3: Fix darwin build
Date: Mon, 04 Jun 2018 14:39:59 +0000
Message-ID: <41450.c394378601@nixpkgs.nixlore.dev>
In-Reply-To: <41450@nixpkgs.nixlore.dev>
References: <41450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41450#issuecomment-394378601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41450&attempt_id=b69d2246-8956-43f6-b17b-a9a1ab417e76)

Attempted: eigen3_3

Partial log (click to expand)
```
-- Installing: /nix/store/pq0xay52v0n1wsprhbz4mwd61kgidxwb-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/TensorSymmetry/Symmetry.h
-- Installing: /nix/store/pq0xay52v0n1wsprhbz4mwd61kgidxwb-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/TensorSymmetry/DynamicSymmetry.h
-- Installing: /nix/store/pq0xay52v0n1wsprhbz4mwd61kgidxwb-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/TensorSymmetry/StaticSymmetry.h
-- Installing: /nix/store/pq0xay52v0n1wsprhbz4mwd61kgidxwb-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/TensorSymmetry/util
-- Installing: /nix/store/pq0xay52v0n1wsprhbz4mwd61kgidxwb-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/TensorSymmetry/util/TemplateGroupTheory.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pq0xay52v0n1wsprhbz4mwd61kgidxwb-eigen-3.3.4
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pq0xay52v0n1wsprhbz4mwd61kgidxwb-eigen-3.3.4
checking for references to /build in /nix/store/pq0xay52v0n1wsprhbz4mwd61kgidxwb-eigen-3.3.4...
```
