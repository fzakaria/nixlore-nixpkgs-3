From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slurm: fix default module parameters, update documenation
Date: Thu, 24 May 2018 15:12:20 +0000
Message-ID: <41016.c391751241@nixpkgs.nixlore.dev>
In-Reply-To: <41016@nixpkgs.nixlore.dev>
References: <41016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41016#issuecomment-391751241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41016&attempt_id=c0e611cf-b580-48bf-83ed-5cbd156abdc8)

Attempted: tests.slurm

Partial log (click to expand)
```
3 out of 3 tests succeeded
test script finished in 25.76s
cleaning up
killing node1 (pid 627)
killing control (pid 640)
killing node2 (pid 653)
killing node3 (pid 666)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/1clxvvhfhyb0nml3v5y72wixrxxsjwmr-vm-test-run-slurm
```
