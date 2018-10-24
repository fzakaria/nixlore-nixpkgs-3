From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.dlib: 19.13 -> 19.16
Date: Wed, 24 Oct 2018 19:54:46 +0000
Message-ID: <49070.c432805210@nixpkgs.nixlore.dev>
In-Reply-To: <49070@nixpkgs.nixlore.dev>
References: <49070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49070#issuecomment-432805210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49070&attempt_id=de9db4f1-6022-4611-a092-09e23cfff8ef)

Attempted: python36Packages.dlib

Partial log (click to expand)
```
[ 97%] Building CXX object CMakeFiles/dlib_python.dir/src/numpy_returns.cpp.o
[ 98%] Building CXX object CMakeFiles/dlib_python.dir/src/line.cpp.o
[100%] Linking CXX shared module /build/source/dlib.cpython-36m-x86_64-linux-gnu.so
[100%] Built target dlib_python
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/source, inifile:
/nix/store/9pifap75pkb9ifmdqh0irn8wgc3q38s6-stdenv-linux/setup: line 1298:  2835 Illegal instruction     /nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3.6m nix_run_setup test
builder for '/nix/store/c8idrynyfdfgnj357zjjs5kq2d0hsqj2-python3.6-dlib-19.16.drv' failed with exit code 132
error: build of '/nix/store/c8idrynyfdfgnj357zjjs5kq2d0hsqj2-python3.6-dlib-19.16.drv' failed
```
