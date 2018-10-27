From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: 18.08.1.1 -> 18.08.3.1, pyslurm: 20180908 -> 18.08.3
Date: Sat, 27 Oct 2018 21:01:09 +0000
Message-ID: <49309.c433654916@nixpkgs.nixlore.dev>
In-Reply-To: <49309@nixpkgs.nixlore.dev>
References: <49309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49309#issuecomment-433654916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49309&attempt_id=e7ba3abd-dd3c-4d49-b114-8c78963ff66b)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 198.51s
cleaning up
killing control (pid 631)
killing node3 (pid 643)
killing node1 (pid 657)
killing submit (pid 670)
killing node2 (pid 683)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/456939yk19xwvpwiywm9yhz44bc9n849-vm-test-run-slurm
```
