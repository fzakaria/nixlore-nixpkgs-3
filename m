From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sun, 02 Sep 2018 04:56:58 +0000
Message-ID: <45925.c417905159@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-417905159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=707bc6d3-238d-4208-8946-f00e30391ccf)

Attempted: python27Packages.pyslurm, python36Packages.pyslurm

Partial log (click to expand)
```
INFO:
INFO: Cython version 0.28.3 installed
INFO:
INFO: Clean - checking for objects to clean
INFO: Clean - completed
INFO: Build - Found Slurm header in /nix/store/lvyqbbzjsikpzz9i71dscg04wf4ffh09-slurm-18.08.0-1-dev/include
INFO: Build - Detected Slurm version - 0x120800 (18.08.00)
ERROR: Build - Incorrect slurm version detected, require Slurm-17.11.00 to slurm-17.11.07
builder for '/nix/store/6w3rd43pjg1m3g9w76r1zkcrn2wr035l-python3.6-pyslurm-20180604.drv' failed with exit code 1
error: build of '/nix/store/1s64vk49fl70x8z40k3mylzydprv8n0a-python2.7-pyslurm-20180604.drv', '/nix/store/6w3rd43pjg1m3g9w76r1zkcrn2wr035l-python3.6-pyslurm-20180604.drv' failed
```
