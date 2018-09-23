From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Sun, 23 Sep 2018 07:27:24 +0000
Message-ID: <42619.c423797449@nixpkgs.nixlore.dev>
In-Reply-To: <42619@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#issuecomment-423797449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42619&attempt_id=b1980a35-f2c7-42e9-bff0-fa494291fc94)

Attempted: pythonPackages.block-io, pythonPackages.base58, python3Packages.block-io, python3Packages.base58

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a4yah469vbyf9n1ihsi73nz7y6i63l3d-python3.6-block-io-1.1.8
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4yah469vbyf9n1ihsi73nz7y6i63l3d-python3.6-block-io-1.1.8/lib
patching script interpreter paths in /nix/store/a4yah469vbyf9n1ihsi73nz7y6i63l3d-python3.6-block-io-1.1.8
checking for references to /build in /nix/store/a4yah469vbyf9n1ihsi73nz7y6i63l3d-python3.6-block-io-1.1.8...
/nix/store/c1x9f2k4jp3dv4afkb77ngjk6x64djbz-python2.7-block-io-1.1.8
/nix/store/3az36w97m1m3shrpbv0jk1nkix0y9qiy-python2.7-base58-1.0.0
/nix/store/a4yah469vbyf9n1ihsi73nz7y6i63l3d-python3.6-block-io-1.1.8
/nix/store/qcfyb4p59pcr7sc88fg42syy5imvxd7n-python3.6-base58-1.0.0
```
