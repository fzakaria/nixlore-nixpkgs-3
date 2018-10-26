From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.1.1 -> 18.08.3.1
Date: Fri, 26 Oct 2018 08:57:58 +0000
Message-ID: <49137.c433338323@nixpkgs.nixlore.dev>
In-Reply-To: <49137@nixpkgs.nixlore.dev>
References: <49137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49137#issuecomment-433338323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49137&attempt_id=bd6c4342-ba3b-439d-b1f5-9cc3975a2aeb)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 145.02s
cleaning up
killing control (pid 631)
killing node1 (pid 643)
killing submit (pid 657)
killing node2 (pid 670)
killing node3 (pid 683)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/6yaxfidxw9xrgr3v4adw1m10f84c0ph2-vm-test-run-slurm
```
