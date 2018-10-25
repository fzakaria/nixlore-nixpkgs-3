From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.1.1 -> 18.08.3.1
Date: Thu, 25 Oct 2018 21:36:15 +0000
Message-ID: <49121.c433214078@nixpkgs.nixlore.dev>
In-Reply-To: <49121@nixpkgs.nixlore.dev>
References: <49121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49121#issuecomment-433214078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49121&attempt_id=409be854-11d9-429e-bc97-fa7d8316ea86)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 43.03s
cleaning up
killing node3 (pid 597)
killing submit (pid 609)
killing control (pid 621)
killing node2 (pid 632)
killing node1 (pid 645)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/1yh1n1ldarjc8ijprl2v8gk69xghklqs-vm-test-run-slurm
```
