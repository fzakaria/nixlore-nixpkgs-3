From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Fri, 06 Jul 2018 20:07:32 +0000
Message-ID: <42918.c403133867@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-403133867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=3e4ea5ca-a886-478f-872c-bf92d8953b63)

Attempted: python2.pkgs.cvxopt

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/cssxc3nfsvn3a88dsdjx0wr8wq61xv4v-libc++-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/610adibjkd5h07niii5q0si6kc6cgca1-libc++abi-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/ika0jc7pka2gp485jn4d6har92ycyrxb-compiler-rt-5.0.2-dev/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/shgpngxlby2rw80wbacswld028b61cj7-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/cssxc3nfsvn3a88dsdjx0wr8wq61xv4v-libc++-5.0.2/include' [-Wunused-command-line-argument]
building of '/nix/store/8738r52can3dwx2crgbzxbd6i2whip9r-atlas-3.10.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/mjmsqf8v1bn0v4c4mdrwvimdpilnk6a6-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9yk0gicww0ixxm6l0f4pfmjkqljlpg7w-openblas-liblapack-join.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8k3i8jh2sh9sw69r03m4lg34hawrzklz-python2.7-cvxopt-1.2.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8k3i8jh2sh9sw69r03m4lg34hawrzklz-python2.7-cvxopt-1.2.0.drv' failed
```
