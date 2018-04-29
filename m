From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-18.03] slurm: Fix CVE-2018-7033
Date: Sun, 29 Apr 2018 04:46:45 +0000
Message-ID: <39668.c385225595@nixpkgs.nixlore.dev>
In-Reply-To: <39668@nixpkgs.nixlore.dev>
References: <39668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39668#issuecomment-385225595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39668&attempt_id=e622baab-8225-4b37-b6a2-c739754600a3)

Attempted: slurm

Partial log (click to expand)
```
Hunk #2 succeeded at 87 (offset 2 lines).
Hunk #3 succeeded at 829 (offset 26 lines).
1 out of 3 hunks FAILED -- saving rejects to file src/common/pack.c.rej
patching file src/common/pack.h
Hunk #1 succeeded at 126 (offset 1 line).
Hunk #2 succeeded at 337 (offset 1 line).
patching file src/common/slurm_xlator.h
Hunk #1 succeeded at 258 (offset 9 lines).
builder for '/nix/store/9s7w5iw488qypzk0sqckvs0qpgzk5x3z-slurm-17.11.3.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/9s7w5iw488qypzk0sqckvs0qpgzk5x3z-slurm-17.11.3.drv' failed
```
