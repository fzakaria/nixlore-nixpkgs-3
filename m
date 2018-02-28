From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 16.1 -> 17
Date: Wed, 28 Feb 2018 19:31:24 +0000
Message-ID: <35694.c369355448@nixpkgs.nixlore.dev>
In-Reply-To: <35694@nixpkgs.nixlore.dev>
References: <35694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35694#issuecomment-369355448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35694&attempt_id=7061e153-3094-4094-a4c8-9f4ed197ae52)

Partial log (click to expand)
```
  CC       arch.lo
  CCLD     libopalutil.la
ar: `u' modifier ignored since `D' is the default (see `U')
make[3]: Leaving directory '/build/openmpi-3.0.0/opal/util'
make[2]: Leaving directory '/build/openmpi-3.0.0/opal/util'
Making all in mca/base
make[2]: Entering directory '/build/openmpi-3.0.0/opal/mca/base'
  CC       mca_base_close.lo
building of '/nix/store/xjzyp54mh90gi7fplh0zsdlcgbwrg6nb-openmpi-3.0.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/xjzyp54mh90gi7fplh0zsdlcgbwrg6nb-openmpi-3.0.0.drv' failed
```
