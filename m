From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Tue, 03 Jul 2018 16:47:42 +0000
Message-ID: <42918.c402222024@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-402222024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=9cbf5bf9-e9f6-429b-9803-ef0606f2bc6a)

Attempted: sage.lib

Partial log (click to expand)
```
shrinking /nix/store/xw4nv1kqjh6fyfm8sv9583f770qn4yix-eclib-20171219/bin/solve_legendre
shrinking /nix/store/xw4nv1kqjh6fyfm8sv9583f770qn4yix-eclib-20171219/bin/solve_conic
shrinking /nix/store/xw4nv1kqjh6fyfm8sv9583f770qn4yix-eclib-20171219/lib/libec.so.4.0.0
gzipping man pages under /nix/store/xw4nv1kqjh6fyfm8sv9583f770qn4yix-eclib-20171219/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xw4nv1kqjh6fyfm8sv9583f770qn4yix-eclib-20171219/lib  /nix/store/xw4nv1kqjh6fyfm8sv9583f770qn4yix-eclib-20171219/bin
patching script interpreter paths in /nix/store/xw4nv1kqjh6fyfm8sv9583f770qn4yix-eclib-20171219
checking for references to /build in /nix/store/xw4nv1kqjh6fyfm8sv9583f770qn4yix-eclib-20171219...
cannot build derivation '/nix/store/5f9gfbd94jyb50dsw2zs52z3iqnkd63g-python2.7-sagelib-8.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/5f9gfbd94jyb50dsw2zs52z3iqnkd63g-python2.7-sagelib-8.2.drv' failed
```
