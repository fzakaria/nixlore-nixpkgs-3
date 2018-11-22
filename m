From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: set slurmd KillMode and add extraConfigPaths
Date: Thu, 22 Nov 2018 11:01:21 +0000
Message-ID: <50862.c440994330@nixpkgs.nixlore.dev>
In-Reply-To: <50862@nixpkgs.nixlore.dev>
References: <50862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50862#issuecomment-440994330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50862&attempt_id=481b99e5-1c97-4d03-ac98-d93d22dce0f0)

Attempted: nixosTests.slurm

Partial log (click to expand)
```
killing node2 (pid 597)
killing node1 (pid 609)
killing node3 (pid 621)
killing control (pid 633)
killing dbd (pid 645)
killing submit (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/4sj5qcykcmxg6m1nyv6hk6s4jbicaxmy-vm-test-run-slurm.drv' failed with exit code 1
error: build of '/nix/store/4sj5qcykcmxg6m1nyv6hk6s4jbicaxmy-vm-test-run-slurm.drv' failed
```
