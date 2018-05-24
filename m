From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slurm: fix default module parameters, update documenation
Date: Thu, 24 May 2018 14:14:57 +0000
Message-ID: <41016.c391730745@nixpkgs.nixlore.dev>
In-Reply-To: <41016@nixpkgs.nixlore.dev>
References: <41016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41016#issuecomment-391730745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41016&attempt_id=78b41974-eb39-48b7-bcb1-2e6f66fda837)

Attempted: tests.slurm

Partial log (click to expand)
```
3 out of 3 tests succeeded
test script finished in 34.68s
cleaning up
killing node3 (pid 593)
killing node1 (pid 605)
killing node2 (pid 617)
killing control (pid 629)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rp14m7d2b9wqnbrrsw38xalsxswc1lhw-vm-test-run-slurm
```
