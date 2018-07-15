From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cvxopt: temporarily disable tests
Date: Sun, 15 Jul 2018 09:41:21 +0000
Message-ID: <43564.c405079323@nixpkgs.nixlore.dev>
In-Reply-To: <43564@nixpkgs.nixlore.dev>
References: <43564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43564#issuecomment-405079323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43564&attempt_id=012420d0-6e66-482a-8028-4caff301d03d)

Attempted: python2Packages.cvxopt, python3Packages.cvxopt

Partial log (click to expand)
```
shrinking /nix/store/9sjwlnq0jqc8nsjcv3lm6vqgjsc4bxi0-python3.6-cvxopt-1.2.0/lib/python3.6/site-packages/cvxopt/gsl.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/9sjwlnq0jqc8nsjcv3lm6vqgjsc4bxi0-python3.6-cvxopt-1.2.0/lib/python3.6/site-packages/cvxopt/lapack.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/9sjwlnq0jqc8nsjcv3lm6vqgjsc4bxi0-python3.6-cvxopt-1.2.0/lib/python3.6/site-packages/cvxopt/misc_solvers.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/9sjwlnq0jqc8nsjcv3lm6vqgjsc4bxi0-python3.6-cvxopt-1.2.0/lib/python3.6/site-packages/cvxopt/umfpack.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9sjwlnq0jqc8nsjcv3lm6vqgjsc4bxi0-python3.6-cvxopt-1.2.0/lib
patching script interpreter paths in /nix/store/9sjwlnq0jqc8nsjcv3lm6vqgjsc4bxi0-python3.6-cvxopt-1.2.0
checking for references to /build in /nix/store/9sjwlnq0jqc8nsjcv3lm6vqgjsc4bxi0-python3.6-cvxopt-1.2.0...
/nix/store/79fm0zpmpmqafx2r9l7lsanm3p1n0rv7-python2.7-cvxopt-1.2.0
/nix/store/9sjwlnq0jqc8nsjcv3lm6vqgjsc4bxi0-python3.6-cvxopt-1.2.0
```
