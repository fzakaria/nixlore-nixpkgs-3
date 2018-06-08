From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munge: run munge as user munge instead of root.
Date: Fri, 08 Jun 2018 23:10:25 +0000
Message-ID: <41509.c395916303@nixpkgs.nixlore.dev>
In-Reply-To: <41509@nixpkgs.nixlore.dev>
References: <41509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41509#issuecomment-395916303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41509&attempt_id=772255b0-0507-490d-bd1b-ab193212906c)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 28.03s
cleaning up
killing submit (pid 627)
killing node2 (pid 640)
killing control (pid 653)
killing node3 (pid 666)
killing node1 (pid 679)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/wdb8yd7z4isk9np1vr9qmns90ax0fgy0-vm-test-run-slurm
```
