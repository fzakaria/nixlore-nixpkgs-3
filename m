From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.1.1 -> 18.08.3.1
Date: Fri, 26 Oct 2018 08:38:11 +0000
Message-ID: <49137.c433332794@nixpkgs.nixlore.dev>
In-Reply-To: <49137@nixpkgs.nixlore.dev>
References: <49137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49137#issuecomment-433332794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49137&attempt_id=5d6415ba-fc9a-4515-8ee8-47fc26c2fa51)

Attempted: python36Packages.pyslurm

Partial log (click to expand)
```
INFO:
INFO: Cython version 0.28.5 installed
INFO:
INFO: Clean - checking for objects to clean
INFO: Clean - completed
INFO: Build - Found Slurm header in /nix/store/d3phdx60nw0xvmpkgmi7a7s2ah3zklpk-slurm-18.08.3.1-dev/include
INFO: Build - Detected Slurm version - 0x120803 (18.08.03)
ERROR: Build - Incorrect slurm version detected, require Slurm-18.08.00 to slurm-18.08.00
builder for '/nix/store/jds087skiac2y68klzk7gklhnsf4pbgk-python3.6-pyslurm-20180908.drv' failed with exit code 1
error: build of '/nix/store/jds087skiac2y68klzk7gklhnsf4pbgk-python3.6-pyslurm-20180908.drv' failed
```
