From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: grpcio: 1.12.1 -> 1.13.0
Date: Mon, 02 Jul 2018 14:18:54 +0000
Message-ID: <42854.c401820843@nixpkgs.nixlore.dev>
In-Reply-To: <42854@nixpkgs.nixlore.dev>
References: <42854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42854#issuecomment-401820843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42854&attempt_id=c393f732-6ca0-4e6d-9d40-071ecd3ccfb5)

Attempted: python2.pkgs.grpcio, python3.pkgs.grpcio

Partial log (click to expand)
```
running build_ext
copying python_build/lib.linux-x86_64-3.6/grpc/_cython/cygrpc.cpython-36m-x86_64-linux-gnu.so -> src/python/grpcio/grpc/_cython
Found cython-generated files...

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/va906zlih29xv39ci302agc2c4lpswcl-python2.7-grpcio-1.13.0
/nix/store/yn5ncx58a1gqdx4rxm8ylzf979qxmvr2-python3.6-grpcio-1.13.0
```
