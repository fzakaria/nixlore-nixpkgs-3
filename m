From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.1.1 -> 18.08.3.1
Date: Fri, 26 Oct 2018 08:38:02 +0000
Message-ID: <49137.c433332751@nixpkgs.nixlore.dev>
In-Reply-To: <49137@nixpkgs.nixlore.dev>
References: <49137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49137#issuecomment-433332751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49137&attempt_id=29319ff6-4bfa-4c96-85c4-004411880fcb)

Attempted: python36Packages.pyslurm

Partial log (click to expand)
```
INFO:
INFO: Cython version 0.28.5 installed
INFO:
INFO: Clean - checking for objects to clean
INFO: Clean - completed
INFO: Build - Found Slurm header in /nix/store/awgqzm0f0bf9xh5mdicb8wvf1vwmj2fs-slurm-18.08.3.1-dev/include
INFO: Build - Detected Slurm version - 0x120803 (18.08.03)
ERROR: Build - Incorrect slurm version detected, require Slurm-18.08.00 to slurm-18.08.00
builder for '/nix/store/wypl50vb6jd12lk5v54ar8q35syrvg31-python3.6-pyslurm-20180908.drv' failed with exit code 1
error: build of '/nix/store/wypl50vb6jd12lk5v54ar8q35syrvg31-python3.6-pyslurm-20180908.drv' failed
```
