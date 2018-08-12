From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/grpcio: fix darwin build
Date: Sun, 12 Aug 2018 10:32:33 +0000
Message-ID: <44902.c412333616@nixpkgs.nixlore.dev>
In-Reply-To: <44902@nixpkgs.nixlore.dev>
References: <44902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44902#issuecomment-412333616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44902&attempt_id=92e63b0e-29da-41e6-8cf0-44ee02b3821d)

Attempted: python27Packages.grpcio, python36Packages.grpcio

Partial log (click to expand)
```
running build_ext
copying python_build/lib.linux-x86_64-3.6/grpc/_cython/cygrpc.cpython-36m-x86_64-linux-gnu.so -> src/python/grpcio/grpc/_cython
Found cython-generated files...

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/449g9gi0lwjkmk2y0q7dn3n9hvqix9gg-python2.7-grpcio-1.13.0
/nix/store/crw9avyjjc2cn4qck6nckywdjhlr9chq-python3.6-grpcio-1.13.0
```
