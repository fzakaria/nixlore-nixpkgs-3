From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.multiprocess: 0.70.4 -> 0.70.6.1
Date: Wed, 15 Aug 2018 04:08:06 +0000
Message-ID: <45047.c413088630@nixpkgs.nixlore.dev>
In-Reply-To: <45047@nixpkgs.nixlore.dev>
References: <45047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45047#issuecomment-413088630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45047&attempt_id=0377f720-5f43-4909-bfde-a5bfac071375)

Attempted: python2Packages.multiprocess, python3Packages.multiprocess.

Partial log (click to expand)
```
/build/multiprocess-0.70.6.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g7kpq6lqrn46gq2d4h1bnx6zxs8y6rrk-python3.6-multiprocess-0.70.6.1
shrinking /nix/store/g7kpq6lqrn46gq2d4h1bnx6zxs8y6rrk-python3.6-multiprocess-0.70.6.1/lib/python3.6/site-packages/_multiprocess.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7kpq6lqrn46gq2d4h1bnx6zxs8y6rrk-python3.6-multiprocess-0.70.6.1/lib
patching script interpreter paths in /nix/store/g7kpq6lqrn46gq2d4h1bnx6zxs8y6rrk-python3.6-multiprocess-0.70.6.1
checking for references to /build in /nix/store/g7kpq6lqrn46gq2d4h1bnx6zxs8y6rrk-python3.6-multiprocess-0.70.6.1...
/nix/store/8jjmsk8hs3nfjmcw8lrjhplqhd5gp1d7-python2.7-multiprocess-0.70.6.1
/nix/store/g7kpq6lqrn46gq2d4h1bnx6zxs8y6rrk-python3.6-multiprocess-0.70.6.1
```
