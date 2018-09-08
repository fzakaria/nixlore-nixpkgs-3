From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sat, 08 Sep 2018 21:53:45 +0000
Message-ID: <45925.c419675316@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-419675316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=16844f80-6745-4cdf-a080-19537034438f)

Attempted: python36Packages.pyslurm

Partial log (click to expand)
```
Successfully installed pyslurm-18.8.0.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n05g43f2bha5iqga5vx5vaksralvyr1i-python3.6-pyslurm-20180908
shrinking /nix/store/n05g43f2bha5iqga5vx5vaksralvyr1i-python3.6-pyslurm-20180908/lib/python3.6/site-packages/pyslurm/pyslurm.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n05g43f2bha5iqga5vx5vaksralvyr1i-python3.6-pyslurm-20180908/lib
patching script interpreter paths in /nix/store/n05g43f2bha5iqga5vx5vaksralvyr1i-python3.6-pyslurm-20180908
checking for references to /build in /nix/store/n05g43f2bha5iqga5vx5vaksralvyr1i-python3.6-pyslurm-20180908...
/nix/store/n05g43f2bha5iqga5vx5vaksralvyr1i-python3.6-pyslurm-20180908
```
