From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/grpcio: fix darwin build
Date: Sun, 12 Aug 2018 10:39:36 +0000
Message-ID: <44902.c412333961@nixpkgs.nixlore.dev>
In-Reply-To: <44902@nixpkgs.nixlore.dev>
References: <44902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44902#issuecomment-412333961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44902&attempt_id=9afb1bf1-e923-48c6-9aca-8a2f8f7c4aa1)

Attempted: python27Packages.grpcio, python36Packages.grpcio

Partial log (click to expand)
```
running build_ext
Found cython-generated files...
copying python_build/lib.linux-aarch64-2.7/grpc/_cython/cygrpc.so -> src/python/grpcio/grpc/_cython

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/plw09m3nxwdnv8r6yc8wx2408jfar28a-python2.7-grpcio-1.13.0
/nix/store/jjzk1slynj8jribp8apx623a910mh7y3-python3.6-grpcio-1.13.0
```
