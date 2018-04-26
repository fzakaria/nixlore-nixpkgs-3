From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pytaglib: init at 1.4.3
Date: Thu, 26 Apr 2018 08:10:22 +0000
Message-ID: <39498.c384552335@nixpkgs.nixlore.dev>
In-Reply-To: <39498@nixpkgs.nixlore.dev>
References: <39498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39498#issuecomment-384552335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39498&attempt_id=61ea26fe-8ed5-4c27-ae70-6bcc8e144989)

Attempted: python2.pkgs.pytaglib, python3.pkgs.pytaglib

Partial log (click to expand)
```
khavkine1.cpp: In function ‘PyObject* __pyx_f_9khavkine1___pyx_unpickle_T__set_state(__pyx_obj_9khavkine1_T*, PyObject*)’:
khavkine1.cpp:1916:7: warning: ‘__pyx_t_2’ may be used uninitialized in this function [-Wmaybe-uninitialized]
   int __pyx_t_2[1];
       ^~~~~~~~~
==============================
building of '/nix/store/g9ccyb85m5kxbfb3gy26840d90qxsf9k-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
building of '/nix/store/l60jan1mgs2yd0lnkmsprzjapx4rynv9-python3.6-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/7dlrpzp5w8qii93i4n825djvmlxpxay7-python2.7-pytaglib-1.4.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5wgmvh51v19hr5zmkpjl4nj2pkahr8xd-python3.6-pytaglib-1.4.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5wgmvh51v19hr5zmkpjl4nj2pkahr8xd-python3.6-pytaglib-1.4.3.drv', '/nix/store/7dlrpzp5w8qii93i4n825djvmlxpxay7-python2.7-pytaglib-1.4.3.drv' failed
```
