From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: grpcio: 1.9.1 -> 1.12.0
Date: Fri, 01 Jun 2018 10:32:57 +0000
Message-ID: <41300.c393841626@nixpkgs.nixlore.dev>
In-Reply-To: <41300@nixpkgs.nixlore.dev>
References: <41300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41300#issuecomment-393841626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41300&attempt_id=6885f5ae-849b-4ddb-9125-88053d8f11a1)

Attempted: python27Packages.grpcio, python36Packages.grpcio

Partial log (click to expand)
```
running build_ext
copying python_build/lib.linux-x86_64-3.6/grpc/_cython/cygrpc.cpython-36m-x86_64-linux-gnu.so -> src/python/grpcio/grpc/_cython
Found cython-generated files...

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/09ssh5j07cgx6c76v8nzrqdk7h6iy8r4-python2.7-grpcio-1.12.0
/nix/store/da2zjkpbx0kkggdc6md11gjagsgwni9v-python3.6-grpcio-1.12.0
```
