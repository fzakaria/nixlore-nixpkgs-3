From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.5 -> 17.11.6
Date: Thu, 17 May 2018 19:58:33 +0000
Message-ID: <40638.c389990290@nixpkgs.nixlore.dev>
In-Reply-To: <40638@nixpkgs.nixlore.dev>
References: <40638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40638#issuecomment-389990290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40638&attempt_id=ed27393b-9647-466b-8d6a-41f229a60db0)

Attempted: python2Packages.pyslurm, python3Packages.pyslurm

Partial log (click to expand)
```
cvardef.cpp:1071:9: warning: variable ‘__pyx_v_a_2d_char_ptr_array’ set but not used [-Wunused-but-set-variable]
   char *__pyx_v_a_2d_char_ptr_array[10][20];
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
cvardef.cpp:1072:10: warning: variable ‘__pyx_v_a_2d_char_ptr_ptr_array’ set but not used [-Wunused-but-set-variable]
   char **__pyx_v_a_2d_char_ptr_ptr_array[10][20];
building of '/nix/store/15z1r7l6n9cljw0a0k09sblnx98wq1zq-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/mpkclkq4myj0sn3l06zkigcmbnrzqyn5-python2.7-pyslurm-20180427.drv': 1 dependencies couldn't be built
building of '/nix/store/xs1k5fm9xwk2jqwmz32jfw98ak3vlpi9-python3.6-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/pyv6hpa35n1b3ig0wp4di6gvzhyi2db8-python3.6-pyslurm-20180427.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/mpkclkq4myj0sn3l06zkigcmbnrzqyn5-python2.7-pyslurm-20180427.drv', '/nix/store/pyv6hpa35n1b3ig0wp4di6gvzhyi2db8-python3.6-pyslurm-20180427.drv' failed
```
