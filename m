From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cython: Disable tests on aarch64
Date: Tue, 05 Jun 2018 22:06:07 +0000
Message-ID: <41453.c394875767@nixpkgs.nixlore.dev>
In-Reply-To: <41453@nixpkgs.nixlore.dev>
References: <41453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41453#issuecomment-394875767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41453&attempt_id=83562ee7-826b-49be-8f77-b355cfa74c26)

Attempted: python36Packages.cython

Partial log (click to expand)
```
   int __pyx_t_2[1];
       ^~~~~~~~~
==============================

=== C/C++ compiler error output: ===
khavkine1.cpp: In function ‘PyObject* __pyx_f_9khavkine1___pyx_unpickle_T__set_state(__pyx_obj_9khavkine1_T*, PyObject*)’:
khavkine1.cpp:1914:7: warning: ‘__pyx_t_2’ may be used uninitialized in this function [-Wmaybe-uninitialized]
   int __pyx_t_2[1];
building of '/nix/store/qz8a66gp92hn3v3aajplyx4r91m07kj5-python3.6-Cython-0.28.2.drv' timed out after 3600 seconds
error: build of '/nix/store/qz8a66gp92hn3v3aajplyx4r91m07kj5-python3.6-Cython-0.28.2.drv' failed
```
