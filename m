From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc: 1.11.3 -> 1.14.3
Date: Mon, 18 Jun 2018 22:13:10 +0000
Message-ID: <42036.c398212256@nixpkgs.nixlore.dev>
In-Reply-To: <42036@nixpkgs.nixlore.dev>
References: <42036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42036#issuecomment-398212256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42036&attempt_id=5f2478ba-cf81-44c0-8c01-3982003e8b6a)

Attempted: openvdb, python27Packages.tables, python36Packages.tables

Partial log (click to expand)
```

=== C/C++ compiler error output: ===
cdef_syntax.cpp: In function ‘PyObject* __pyx_pf_11cdef_syntax_use_cdef(PyObject*)’:
cdef_syntax.cpp:1072:142: warning: variable ‘__pyx_t_1’ set but not used [-Wunused-but-set-variable]
   __pyx_ctuple_9b7e__PyObject__ptr__lParen__ptr__rParen__lParenvoid__rParen__and_PyObject__ptr__lParen__ptr__rParen__lParenvoid__rParen__etc __pyx_t_1;
building of '/nix/store/h20mi12hgrgrir6rl5bfinw7y6wgdqhf-python2.7-Cython-0.28.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wwrf93zirjmsrsn9p3l98vzfmb4psr61-python2.7-tables-3.4.3.drv': 1 dependencies couldn't be built
building of '/nix/store/78pps56kq6qnb7zb2yc6sgfba06ixdmp-python3.6-Cython-0.28.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/mird9vrpd0cy0xs3ccyy45rnp3fiavjq-python3.6-tables-3.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mird9vrpd0cy0xs3ccyy45rnp3fiavjq-python3.6-tables-3.4.3.drv', '/nix/store/wwrf93zirjmsrsn9p3l98vzfmb4psr61-python2.7-tables-3.4.3.drv' failed
```
