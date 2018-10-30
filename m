From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Tue, 30 Oct 2018 19:35:50 +0000
Message-ID: <49348.c434439871@nixpkgs.nixlore.dev>
In-Reply-To: <49348@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#issuecomment-434439871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49348&attempt_id=661928eb-1a47-4d9a-b192-d09598d2733c)

Attempted: tests.slurm

Partial log (click to expand)
```
cleaning up
killing node3 (pid 631)
killing submit (pid 643)
killing dbd (pid 657)
killing node2 (pid 670)
killing node1 (pid 683)
killing control (pid 696)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/aav6afgw5vz5wqgv58df7i4mr0gdjpi9-vm-test-run-slurm
```
