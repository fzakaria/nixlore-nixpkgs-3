From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.5 -> 17.11.6
Date: Thu, 17 May 2018 17:34:34 +0000
Message-ID: <40638.c389947745@nixpkgs.nixlore.dev>
In-Reply-To: <40638@nixpkgs.nixlore.dev>
References: <40638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40638#issuecomment-389947745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40638&attempt_id=d132a22e-aa64-4273-9085-5965a3a5db91)

Attempted: python2Packages.pyslurm, python3Packages.pyslurm

Partial log (click to expand)
```
INFO:
INFO: Cython version 0.28.1 installed
INFO:
INFO: Clean - checking for objects to clean
INFO: Clean - completed
INFO: Build - Found Slurm header in /nix/store/0zdhjnlf6xjjj96aw439mylqj4mkhpj5-slurm-17.11.6-dev/include
INFO: Build - Detected Slurm version - 0x110b06 (17.11.06)
ERROR: Build - Incorrect slurm version detected, require Slurm-17.11.00 to slurm-17.11.05
builder for '/nix/store/hk0id3ciiq489mvy4zf5l4y3276n7lh2-python3.6-pyslurm-20180427.drv' failed with exit code 1
error: build of '/nix/store/4s92c138rw10g6jj11mpb5gz228pfmcv-python2.7-pyslurm-20180427.drv', '/nix/store/hk0id3ciiq489mvy4zf5l4y3276n7lh2-python3.6-pyslurm-20180427.drv' failed
```
