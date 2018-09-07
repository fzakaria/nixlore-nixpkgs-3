From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyslurm: 20180604 -> 20180811
Date: Fri, 07 Sep 2018 06:24:39 +0000
Message-ID: <46187.c419336043@nixpkgs.nixlore.dev>
In-Reply-To: <46187@nixpkgs.nixlore.dev>
References: <46187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46187#issuecomment-419336043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46187&attempt_id=dfba239b-c33e-4149-9aa6-7f97912bf28d)

Attempted: python27Packages.pyslurm, python36Packages.pyslurm

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7zvh66z1d4f1080n0ndmg67j5gfiacbv-python3.6-pyslurm-20180811
shrinking /nix/store/7zvh66z1d4f1080n0ndmg67j5gfiacbv-python3.6-pyslurm-20180811/lib/python3.6/site-packages/pyslurm/pyslurm.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7zvh66z1d4f1080n0ndmg67j5gfiacbv-python3.6-pyslurm-20180811/lib
patching script interpreter paths in /nix/store/7zvh66z1d4f1080n0ndmg67j5gfiacbv-python3.6-pyslurm-20180811
checking for references to /build in /nix/store/7zvh66z1d4f1080n0ndmg67j5gfiacbv-python3.6-pyslurm-20180811...
/nix/store/z8lwb3g16w44gpfi9kyliyfnaxx5igk8-python2.7-pyslurm-20180811
/nix/store/7zvh66z1d4f1080n0ndmg67j5gfiacbv-python3.6-pyslurm-20180811
```
