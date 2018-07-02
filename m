From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: grpcio: 1.12.1 -> 1.13.0
Date: Mon, 02 Jul 2018 14:25:49 +0000
Message-ID: <42854.c401823100@nixpkgs.nixlore.dev>
In-Reply-To: <42854@nixpkgs.nixlore.dev>
References: <42854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42854#issuecomment-401823100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42854&attempt_id=165b68f0-800f-45bf-9148-8ba2e53c55ec)

Attempted: python2.pkgs.grpcio, python3.pkgs.grpcio

Partial log (click to expand)
```
running build_ext
copying python_build/lib.linux-aarch64-3.6/grpc/_cython/cygrpc.cpython-36m-aarch64-linux-gnu.so -> src/python/grpcio/grpc/_cython
Found cython-generated files...

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/k4g0109qm8wkd8x73d0szmk6l5xp8nia-python2.7-grpcio-1.13.0
/nix/store/hd30zgs98hap81hrpx89218hh2accsmx-python3.6-grpcio-1.13.0
```
