From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-18.03] slurm: 17.11.3 -> 17.11.5 (Fix CVE-2018-7033)
Date: Sun, 29 Apr 2018 21:29:34 +0000
Message-ID: <39688.c385283320@nixpkgs.nixlore.dev>
In-Reply-To: <39688@nixpkgs.nixlore.dev>
References: <39688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39688#issuecomment-385283320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39688&attempt_id=11e387e6-96c2-49ca-9d25-16a6b94e3043)

Attempted: python2Packages.pyslurm

Partial log (click to expand)
```
INFO:
INFO: Cython version 0.27.3 installed
INFO:
INFO: Clean - checking for objects to clean
INFO: Clean - completed
INFO: Build - Found Slurm header in /nix/store/x393k3h123fcwsq6w86vy5m090pbp4yr-slurm-17.11.5-dev/include
INFO: Build - Detected Slurm version - 0x110b05 (17.11.05)
ERROR: Build - Incorrect slurm version detected, require Slurm-17.11.00 to slurm-17.11.03
builder for '/nix/store/r62a0dbb46h00nq7x5419hy0x7wg8f0p-python2.7-pyslurm-20170302.drv' failed with exit code 1
error: build of '/nix/store/r62a0dbb46h00nq7x5419hy0x7wg8f0p-python2.7-pyslurm-20170302.drv' failed
```
