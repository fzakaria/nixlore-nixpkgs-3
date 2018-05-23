From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Wed, 23 May 2018 17:18:30 +0000
Message-ID: <40816.c391429305@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-391429305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40816&attempt_id=40b0b6b4-7caa-4cac-9ba0-c8d02196bee1)

Attempted: pythonPackages.btchip

Partial log (click to expand)
```
   char *__pyx_v_a_2d_char_ptr_array[10][20];
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
cvardef.cpp:1074:10: warning: variable ‘__pyx_v_a_2d_char_ptr_ptr_array’ set but not used [-Wunused-but-set-variable]
   char **__pyx_v_a_2d_char_ptr_ptr_array[10][20];
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
==============================
building of '/nix/store/xpg1zk3gwmlapnsvlmvw3p3zizs7c3ky-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/mihrcbgm4prc9gw1xxkr4hh6jh6fhfc8-python2.7-hidapi-0.7.99.post21.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aql3hc2rgsvxa8jhap5lmv0k0nsn98h3-python2.7-btchip-python-0.1.27.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/aql3hc2rgsvxa8jhap5lmv0k0nsn98h3-python2.7-btchip-python-0.1.27.drv' failed
```
