From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: add lz4 dependency
Date: Sat, 06 Oct 2018 21:21:46 +0000
Message-ID: <47922.c427607205@nixpkgs.nixlore.dev>
In-Reply-To: <47922@nixpkgs.nixlore.dev>
References: <47922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47922#issuecomment-427607205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47922&attempt_id=4e60a5eb-8a4d-40cb-b042-63632e0bd723)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 328.67s
cleaning up
killing node3 (pid 631)
killing node1 (pid 643)
killing control (pid 657)
killing submit (pid 670)
killing node2 (pid 683)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/yiv5yxvrj2aqjcxbn5cpg1anx9gyhayh-vm-test-run-slurm
```
