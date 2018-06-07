From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: remove patch that's no longer needed (PR merged)
Date: Thu, 07 Jun 2018 18:24:14 +0000
Message-ID: <41639.c395518382@nixpkgs.nixlore.dev>
In-Reply-To: <41639@nixpkgs.nixlore.dev>
References: <41639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41639#issuecomment-395518382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41639&attempt_id=cb921d92-aa64-477e-bfd4-88b5bfb3dcbd)

Attempted: openblas

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/j9wm8cmpszcyfcl8lsbn0j3zw1cxjx09-libc++-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/j9wm8cmpszcyfcl8lsbn0j3zw1cxjx09-libc++-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/jm3ac6lisvvlkqixxc4aih578w6makzx-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/jm3ac6lisvvlkqixxc4aih578w6makzx-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
gfortran -O2 -m128bit-long-double -Wall -m64 -fdefault-integer-8 -fPIC -c -o clahef_rk.o clahef_rk.f
gfortran -O2 -m128bit-long-double -Wall -m64 -fdefault-integer-8 -fPIC -c -o clahqr.o clahqr.f
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
building of '/nix/store/2qbmcg7dmmdh2b67val4jdacgmdp9ar0-openblas-0.3.0.drv' timed out after 1800 seconds
error: build of '/nix/store/2qbmcg7dmmdh2b67val4jdacgmdp9ar0-openblas-0.3.0.drv' failed
```
