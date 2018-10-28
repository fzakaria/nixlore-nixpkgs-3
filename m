From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Sun, 28 Oct 2018 14:53:54 +0000
Message-ID: <49348.c433712675@nixpkgs.nixlore.dev>
In-Reply-To: <49348@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#issuecomment-433712675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49348&attempt_id=58d5bbb5-4610-474f-a571-2efa316e63f5)

Attempted: tests.slurm

Partial log (click to expand)
```
cleaning up
killing node1 (pid 597)
killing node2 (pid 609)
killing submit (pid 621)
killing node3 (pid 632)
killing control (pid 644)
killing dbd (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/dbnh2n7gy2v0wl2mjmvr2yq9vwkaqrdi-vm-test-run-slurm
```
