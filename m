From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/grpcio: fix darwin build
Date: Sun, 12 Aug 2018 10:30:01 +0000
Message-ID: <44902.c412333475@nixpkgs.nixlore.dev>
In-Reply-To: <44902@nixpkgs.nixlore.dev>
References: <44902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44902#issuecomment-412333475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44902&attempt_id=fca1473a-03ea-4f4d-b1aa-8f8679af38d7)

Attempted: python27Packages.grpcio, python36Packages.grpcio

Partial log (click to expand)
```
OK
copying python_build/lib.macosx-10.7-x86_64-3.6/grpc/_cython/cygrpc.cpython-36m-darwin.so -> src/python/grpcio/grpc/_cython
Found cython-generated files...

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/nks3f3yhmasz62si2i0z6hfp3jf737s2-python2.7-grpcio-1.13.0
/nix/store/nhsnnvlbz9glnyjp0w0336vrr6cqzynm-python3.6-grpcio-1.13.0
```
