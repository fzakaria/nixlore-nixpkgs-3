From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grpcio: 1.9.1 -> 1.10.0; fix build
Date: Sat, 24 Mar 2018 18:38:48 +0000
Message-ID: <37716.c375915213@nixpkgs.nixlore.dev>
In-Reply-To: <37716@nixpkgs.nixlore.dev>
References: <37716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37716#issuecomment-375915213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37716&attempt_id=2a255ad2-34a2-4aec-bbf9-493655bbf7ad)

Attempted: python2.pkgs.grpcio, python3.pkgs.grpcio

Partial log (click to expand)
```
running build_ext
copying python_build/lib.linux-aarch64-3.6/grpc/_cython/cygrpc.cpython-36m-aarch64-linux-gnu.so -> src/python/grpcio/grpc/_cython
Found cython-generated files...

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/xxb49k28pqdzm64jz12irzhj3gv4al0y-python2.7-grpcio-1.10.0
/nix/store/276f7ww84pz2m6lnnswrlakzhy8yi7cf-python3.6-grpcio-1.10.0
```
