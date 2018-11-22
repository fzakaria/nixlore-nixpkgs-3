From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: set slurmd KillMode and add extraConfigPaths
Date: Thu, 22 Nov 2018 12:08:16 +0000
Message-ID: <50862.c441010667@nixpkgs.nixlore.dev>
In-Reply-To: <50862@nixpkgs.nixlore.dev>
References: <50862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50862#issuecomment-441010667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50862&attempt_id=d6d973e2-4dfb-468c-b0ae-d91abed4acd7)

Attempted: nixosTests.slurm

Partial log (click to expand)
```
killing control (pid 597)
killing node1 (pid 609)
killing dbd (pid 621)
killing node3 (pid 633)
killing node2 (pid 645)
killing submit (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/bhh3gwhq483a4gzx5xxh677lvk121rip-vm-test-run-slurm.drv' failed with exit code 1
error: build of '/nix/store/bhh3gwhq483a4gzx5xxh677lvk121rip-vm-test-run-slurm.drv' failed
```
