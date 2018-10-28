From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Sun, 28 Oct 2018 14:55:26 +0000
Message-ID: <49348.c433712808@nixpkgs.nixlore.dev>
In-Reply-To: <49348@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#issuecomment-433712808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49348&attempt_id=85e3b96c-07a5-4003-86b9-3167938c8677)

Attempted: tests.slurm

Partial log (click to expand)
```
cleaning up
killing submit (pid 631)
killing node1 (pid 643)
killing node2 (pid 657)
killing control (pid 669)
killing dbd (pid 683)
killing node3 (pid 695)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/x9g9jkkibxfwzkwrairwjfp5v33638rj-vm-test-run-slurm
```
