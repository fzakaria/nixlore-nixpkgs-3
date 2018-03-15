From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas, numpy: fix w/musl
Date: Thu, 15 Mar 2018 02:43:27 +0000
Message-ID: <37047.c373242094@nixpkgs.nixlore.dev>
In-Reply-To: <37047@nixpkgs.nixlore.dev>
References: <37047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37047#issuecomment-373242094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37047&attempt_id=6515345c-2f1f-486a-baf2-09542f515a82)

Attempted: python2Packages.numpy, python3Packages.numpy

Partial log (click to expand)
```
Running unit tests for numpy
NumPy version 1.14.2
NumPy relaxed strides checking option: True
NumPy is installed in /nix/store/3rw868hac50jcfbhishn2sgail5bzm1f-python3.6-numpy-1.14.2/lib/python3.6/site-packages/numpy
Python version 3.6.4 (default, Feb 19 2018, 17:16:57) [GCC 4.2.1 Compatible Clang 5.0.1 (tags/RELEASE_501/final)]
nose version 1.3.7
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-5.0: warning: -Wl,-rpath=/private/tmp/nix-build-python3.6-numpy-1.14.2.drv-0/tmpx0byp2pa/libbar.so: 'linker' input unused [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
/private/tmp/nix-build-python3.6-numpy-1.14.2.drv-0/numpy-1.14.2
```
