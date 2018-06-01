From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: grpcio: 1.9.1 -> 1.12.0
Date: Fri, 01 Jun 2018 10:42:28 +0000
Message-ID: <41300.c393843534@nixpkgs.nixlore.dev>
In-Reply-To: <41300@nixpkgs.nixlore.dev>
References: <41300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41300#issuecomment-393843534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41300&attempt_id=f6abd29d-1dbb-40b6-b9e3-48bffbc6c894)

Attempted: python27Packages.grpcio, python36Packages.grpcio

Partial log (click to expand)
```
running build_ext
copying python_build/lib.linux-aarch64-3.6/grpc/_cython/cygrpc.cpython-36m-aarch64-linux-gnu.so -> src/python/grpcio/grpc/_cython
Found cython-generated files...

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/m6n57i7s3y3dqnds09anp2j2pnbzw6cr-python2.7-grpcio-1.12.0
/nix/store/d1274jp6x1ylaq44ana2xkdki1bsqhl5-python3.6-grpcio-1.12.0
```
