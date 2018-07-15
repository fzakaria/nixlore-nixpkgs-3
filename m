From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cvxopt: temporarily disable tests
Date: Sun, 15 Jul 2018 09:40:48 +0000
Message-ID: <43564.c405079298@nixpkgs.nixlore.dev>
In-Reply-To: <43564@nixpkgs.nixlore.dev>
References: <43564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43564#issuecomment-405079298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43564&attempt_id=5e502993-5ddf-46c9-af03-e61b64d8d599)

Attempted: python2Packages.cvxopt, python3Packages.cvxopt

Partial log (click to expand)
```
shrinking /nix/store/2zjw9m926sxawn0ydfw83cb9xsv6hll7-python3.6-cvxopt-1.2.0/lib/python3.6/site-packages/cvxopt/gsl.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/2zjw9m926sxawn0ydfw83cb9xsv6hll7-python3.6-cvxopt-1.2.0/lib/python3.6/site-packages/cvxopt/base.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/2zjw9m926sxawn0ydfw83cb9xsv6hll7-python3.6-cvxopt-1.2.0/lib/python3.6/site-packages/cvxopt/umfpack.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/2zjw9m926sxawn0ydfw83cb9xsv6hll7-python3.6-cvxopt-1.2.0/lib/python3.6/site-packages/cvxopt/misc_solvers.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2zjw9m926sxawn0ydfw83cb9xsv6hll7-python3.6-cvxopt-1.2.0/lib
patching script interpreter paths in /nix/store/2zjw9m926sxawn0ydfw83cb9xsv6hll7-python3.6-cvxopt-1.2.0
checking for references to /build in /nix/store/2zjw9m926sxawn0ydfw83cb9xsv6hll7-python3.6-cvxopt-1.2.0...
/nix/store/n7rgqmj4ywwnwkm96dy4pa47ic4cjidi-python2.7-cvxopt-1.2.0
/nix/store/2zjw9m926sxawn0ydfw83cb9xsv6hll7-python3.6-cvxopt-1.2.0
```
