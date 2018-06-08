From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munge: run munge as user munge instead of root.
Date: Fri, 08 Jun 2018 22:45:30 +0000
Message-ID: <41509.c395912271@nixpkgs.nixlore.dev>
In-Reply-To: <41509@nixpkgs.nixlore.dev>
References: <41509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41509#issuecomment-395912271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41509&attempt_id=12c77720-35f9-44b1-92d6-2340e26ee4ef)

Attempted: tests.slurm

Partial log (click to expand)
```
cleaning up
killing submit (pid 593)
killing node2 (pid 605)
killing node1 (pid 617)
killing node3 (pid 629)
killing control (pid 641)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/3ckhn2yaakzq16hbljangai01incn4cs-vm-test-run-slurm.drv' failed with exit code 255
error: build of '/nix/store/3ckhn2yaakzq16hbljangai01incn4cs-vm-test-run-slurm.drv' failed
```
