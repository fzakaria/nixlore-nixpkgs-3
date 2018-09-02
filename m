From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sun, 02 Sep 2018 04:53:00 +0000
Message-ID: <45925.c417904980@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-417904980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=4e0cdbaf-184e-4662-9d85-7ef07704f453)

Attempted: python27Packages.pyslurm, python36Packages.pyslurm

Partial log (click to expand)
```
INFO:
INFO: Cython version 0.28.3 installed
INFO:
INFO: Clean - checking for objects to clean
INFO: Clean - completed
INFO: Build - Found Slurm header in /nix/store/5d49qj34yjrm8lfycig0swg3yvjja29m-slurm-18.08.0-1-dev/include
INFO: Build - Detected Slurm version - 0x120800 (18.08.00)
ERROR: Build - Incorrect slurm version detected, require Slurm-17.11.00 to slurm-17.11.07
builder for '/nix/store/f8mxrjr04g89z2gqvdhznmdxmx6jd329-python3.6-pyslurm-20180604.drv' failed with exit code 1
error: build of '/nix/store/4g55liskbgins3kwz3c15jipqkbha0p6-python2.7-pyslurm-20180604.drv', '/nix/store/f8mxrjr04g89z2gqvdhznmdxmx6jd329-python3.6-pyslurm-20180604.drv' failed
```
