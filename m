From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashing: init at 2018-02-15
Date: Wed, 11 Apr 2018 21:55:53 +0000
Message-ID: <38813.c380608400@nixpkgs.nixlore.dev>
In-Reply-To: <38813@nixpkgs.nixlore.dev>
References: <38813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38813#issuecomment-380608400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38813&attempt_id=680305f4-333a-4e31-bbc1-b72cbf34829b)

Attempted: dashing

Partial log (click to expand)
```
cannot build derivation '/nix/store/3b45mzdk3xqy7x34p9y620lchyqiyx3k-developer_cmds-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wr3fl3ll4l3pgifz3698lyjl8iy4ym0f-Librpcsvc-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nwaa10mnmzvm0gyiwfn4bbs2ys1arr3s-system_cmds-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3f048yg586qcqnblins5l366drsp24kb-sysctl.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sqh7lrspifmvzl2xchhrdz2vr7fl0rps-procps-compat.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/idswb6hlmc4hlxmivbvmnf0m497c3j76-go-1.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hphlm0s08v3anqafzzj80lx2q8p5gli9-parallel-20180322.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dv1dw5ahhh16sk5944h15z4q43iy6l5a-govers-20150109-3b5f175.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/is3zq6dkxmmh8ajnb585iw1156fh6jl8-dashing-unstable-2018-02-15.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/is3zq6dkxmmh8ajnb585iw1156fh6jl8-dashing-unstable-2018-02-15.drv' failed
```
