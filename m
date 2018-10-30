From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Tue, 30 Oct 2018 19:15:48 +0000
Message-ID: <49348.c434433581@nixpkgs.nixlore.dev>
In-Reply-To: <49348@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#issuecomment-434433581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49348&attempt_id=d0b8c4e4-fb1b-4470-8a10-dfcba0bb2573)

Attempted: tests.slurm

Partial log (click to expand)
```
cleaning up
killing node2 (pid 597)
killing control (pid 608)
killing node1 (pid 621)
killing submit (pid 632)
killing node3 (pid 644)
killing dbd (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/awbasqn491mg72y9nwrb230vkycwqwk8-vm-test-run-slurm
```
