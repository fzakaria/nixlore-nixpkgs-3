From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: add lz4 dependency
Date: Sat, 06 Oct 2018 21:17:35 +0000
Message-ID: <47922.c427606969@nixpkgs.nixlore.dev>
In-Reply-To: <47922@nixpkgs.nixlore.dev>
References: <47922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47922#issuecomment-427606969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47922&attempt_id=9c207ebc-da74-47eb-99c6-47460de4295c)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 59.29s
cleaning up
killing node3 (pid 597)
killing node1 (pid 609)
killing node2 (pid 621)
killing control (pid 633)
killing submit (pid 645)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/aspd2gyq5nwr7p81y1yxynq23y7qrnvs-vm-test-run-slurm
```
