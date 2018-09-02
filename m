From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sun, 02 Sep 2018 01:29:41 +0000
Message-ID: <45925.c417898524@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-417898524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=4c366c86-5280-4be9-8379-d26254e147ef)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 29.67s
cleaning up
killing node2 (pid 631)
killing node1 (pid 643)
killing submit (pid 656)
killing control (pid 670)
killing node3 (pid 683)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/5jrm5cm52yvdll37n7iii5iwwpfhmd8d-vm-test-run-slurm
```
