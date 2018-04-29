From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-17.09] slurm: Fix CVE-2018-7033
Date: Sun, 29 Apr 2018 04:40:29 +0000
Message-ID: <39667.c385225245@nixpkgs.nixlore.dev>
In-Reply-To: <39667@nixpkgs.nixlore.dev>
References: <39667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39667#issuecomment-385225245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39667&attempt_id=121ee3cc-2a28-410c-a9cb-47fcc4e4e1a3)

Attempted: slurm

Partial log (click to expand)
```
patching sources
applying patch /nix/store/05mx50jy7wds16y2wf3c2w3zfvqpkb5m-CVE-2018-7033.patch
patching file NEWS
Hunk #1 FAILED at 32.
1 out of 1 hunk FAILED -- saving rejects to file NEWS.rej
patching file src/common/pack.c
patching file src/common/pack.h
patching file src/common/slurm_xlator.h
builder for '/nix/store/j1a0xhjg3g4b8ycmaq51v7ppkyjf7jss-slurm-17.02.9.drv' failed with exit code 1
error: build of '/nix/store/j1a0xhjg3g4b8ycmaq51v7ppkyjf7jss-slurm-17.02.9.drv' failed
```
