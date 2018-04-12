From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 5.0.0 -> 5.1.0
Date: Thu, 12 Apr 2018 11:24:54 +0000
Message-ID: <38836.c380772077@nixpkgs.nixlore.dev>
In-Reply-To: <38836@nixpkgs.nixlore.dev>
References: <38836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38836#issuecomment-380772077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38836&attempt_id=22b6f4bf-2aa4-44be-8243-b8920de19dab)

Attempted: openvdb

Partial log (click to expand)
```
    popd > /dev/null
Copied libopenvdb to /nix/store/firif9xzzgizin13337znminprn0h2g1-openvdb-5.1.0/lib
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/firif9xzzgizin13337znminprn0h2g1-openvdb-5.1.0
shrinking /nix/store/firif9xzzgizin13337znminprn0h2g1-openvdb-5.1.0/lib/libopenvdb.so.5.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/firif9xzzgizin13337znminprn0h2g1-openvdb-5.1.0/lib
patching script interpreter paths in /nix/store/firif9xzzgizin13337znminprn0h2g1-openvdb-5.1.0
checking for references to /tmp/nix-build-openvdb-5.1.0.drv-0 in /nix/store/firif9xzzgizin13337znminprn0h2g1-openvdb-5.1.0...
/nix/store/firif9xzzgizin13337znminprn0h2g1-openvdb-5.1.0
```
