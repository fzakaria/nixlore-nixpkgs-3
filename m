From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: set slurmd KillMode and add extraConfigPaths
Date: Thu, 22 Nov 2018 12:51:10 +0000
Message-ID: <50862.c441021362@nixpkgs.nixlore.dev>
In-Reply-To: <50862@nixpkgs.nixlore.dev>
References: <50862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50862#issuecomment-441021362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50862&attempt_id=d2be7e0b-d2a4-4a7d-8c87-946a43006157)

Attempted: nixosTests.slurm

Partial log (click to expand)
```
killing dbd (pid 597)
killing node2 (pid 609)
killing control (pid 621)
killing node3 (pid 633)
killing submit (pid 645)
killing node1 (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/lb9a6x4r9gfi9qzwswwwlr8vi0m1zbmw-vm-test-run-slurm.drv' failed with exit code 1
error: build of '/nix/store/lb9a6x4r9gfi9qzwswwwlr8vi0m1zbmw-vm-test-run-slurm.drv' failed
```
