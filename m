From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen 4.8: fix gcc7-related build errors
Date: Mon, 05 Mar 2018 23:45:06 +0000
Message-ID: <36353.c370608374@nixpkgs.nixlore.dev>
In-Reply-To: <36353@nixpkgs.nixlore.dev>
References: <36353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36353#issuecomment-370608374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36353&attempt_id=e358d248-e117-4877-a1e9-e17e6e53752b)

Partial log (click to expand)
```
/nix/store/qymx5a801s2b5z403gb05xdvysqzi5z8-xen-4.8.2/lib/xen/bin/xendomains: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/qymx5a801s2b5z403gb05xdvysqzi5z8-xen-4.8.2/sbin/xen-bugtool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/qymx5a801s2b5z403gb05xdvysqzi5z8-xen-4.8.2/sbin/xen-ringwatch: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
/nix/store/qymx5a801s2b5z403gb05xdvysqzi5z8-xen-4.8.2/sbin/xenmon.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-xen-4.8.2.drv-0 in /nix/store/qymx5a801s2b5z403gb05xdvysqzi5z8-xen-4.8.2...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
moving /nix/store/qymx5a801s2b5z403gb05xdvysqzi5z8-xen-4.8.2/sbin/* to /nix/store/qymx5a801s2b5z403gb05xdvysqzi5z8-xen-4.8.2/bin
```
