From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Wed, 14 Nov 2018 01:27:24 +0000
Message-ID: <50212.c438503078@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438503078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=a2eb0e8e-a1b6-471a-8b1d-d1e0769330a7)

Attempted: pkgsCross.aarch64-multiplatform.talloc, pkgsCross.powernv.talloc, tests.cross.aarch64-multiplatform, tests.cross.musl64, tests.cross.fuloongminipc

The following builds were skipped because they don't evaluate on aarch64-linux: pkgsCross.mingwW64.talloc, tests.cross.mingwW64

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zihfs5b7zv1r7xr6zpgjznqynn51frx0-libxslt-1.1.32-powerpc64le-unknown-linux-gnu-doc
checking for references to /build in /nix/store/zihfs5b7zv1r7xr6zpgjznqynn51frx0-libxslt-1.1.32-powerpc64le-unknown-linux-gnu-doc...
Moving /nix/store/kk6xby9xzwlidsxvigidz3jif0x97cd7-libxslt-1.1.32-powerpc64le-unknown-linux-gnu-bin/bin/xslt-config to /nix/store/qlk5kpcccnp9ir21b5xq1i4qr8g6k1ic-libxslt-1.1.32-powerpc64le-unknown-linux-gnu-dev/bin/xslt-config
rmdir: failed to remove '/nix/store/kk6xby9xzwlidsxvigidz3jif0x97cd7-libxslt-1.1.32-powerpc64le-unknown-linux-gnu-bin/bin': Directory not empty
Moving /nix/store/mp6g4wyjyqcx9yd69pv8fadx1z40kmqk-libxslt-1.1.32-powerpc64le-unknown-linux-gnu/lib/xsltConf.sh to /nix/store/qlk5kpcccnp9ir21b5xq1i4qr8g6k1ic-libxslt-1.1.32-powerpc64le-unknown-linux-gnu-dev/lib/xsltConf.sh
rmdir: failed to remove '/nix/store/mp6g4wyjyqcx9yd69pv8fadx1z40kmqk-libxslt-1.1.32-powerpc64le-unknown-linux-gnu/lib': Directory not empty
Moving /nix/store/58gg9g6pahxz8v0rw35h5isja5zdk600-libxslt-1.1.32-powerpc64le-unknown-linux-gnu-man/share/man/man1 to /nix/store/kk6xby9xzwlidsxvigidz3jif0x97cd7-libxslt-1.1.32-powerpc64le-unknown-linux-gnu-bin/share/man/man1
rmdir: failed to remove '/nix/store/58gg9g6pahxz8v0rw35h5isja5zdk600-libxslt-1.1.32-powerpc64le-unknown-linux-gnu-man/share/man': Directory not empty
cannot build derivation '/nix/store/01f9nmy5gp93lccjjl5ljr7yqlhcyfyq-talloc-2.1.14-powerpc64le-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/01f9nmy5gp93lccjjl5ljr7yqlhcyfyq-talloc-2.1.14-powerpc64le-unknown-linux-gnu.drv', '/nix/store/1s3dv1wpjvcnwnaw94rf9852s07hqimq-test-file-5.34-mipsel-unknown-linux-gnu.drv', '/nix/store/43lqykxfb8fi4apjclvj3f676sc93jml-test-hello-2.10-aarch64-unknown-linux-gnu.drv', '/nix/store/9vkq504ysxh7rba34nbls6yzx81zv8lp-test-hello-2.10-mipsel-unknown-linux-gnu.drv', '/nix/store/j3ir0zhc2mlpb6d8h5mzcsxsp0y69sbh-test-file-5.34-aarch64-unknown-linux-gnu.drv' failed
```
