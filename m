From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: 18.08.1.1 -> 18.08.3.1, pyslurm: 20180908 -> 18.08.3
Date: Sat, 27 Oct 2018 21:27:04 +0000
Message-ID: <49309.c433656481@nixpkgs.nixlore.dev>
In-Reply-To: <49309@nixpkgs.nixlore.dev>
References: <49309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49309#issuecomment-433656481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49309&attempt_id=51d68196-b019-4aa7-ab80-f2ac4430731a)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 58.00s
cleaning up
killing submit (pid 597)
killing control (pid 609)
killing node3 (pid 621)
killing node2 (pid 633)
killing node1 (pid 645)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/xp09gd1ahi1psb0px8hibsqcs5cwbymp-vm-test-run-slurm
```
