From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grpcio: 1.9.1 -> 1.10.0; fix build
Date: Sat, 24 Mar 2018 18:35:41 +0000
Message-ID: <37716.c375915007@nixpkgs.nixlore.dev>
In-Reply-To: <37716@nixpkgs.nixlore.dev>
References: <37716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37716#issuecomment-375915007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37716&attempt_id=dca59eea-a221-43e9-b765-96e6e8b0f787)

Attempted: python2.pkgs.grpcio, python3.pkgs.grpcio

Partial log (click to expand)
```
running build_ext
copying python_build/lib.linux-x86_64-3.6/grpc/_cython/cygrpc.cpython-36m-x86_64-linux-gnu.so -> src/python/grpcio/grpc/_cython
Found cython-generated files...

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/hn8b8n19lsl9g190rnf6q72gh2fr1h6v-python2.7-grpcio-1.10.0
/nix/store/dp3xc4mlypzw2f97kbrv0pwhy1l9mngd-python3.6-grpcio-1.10.0
```
