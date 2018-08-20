From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.7 -> 17.11.9-2
Date: Mon, 20 Aug 2018 14:42:05 +0000
Message-ID: <45375.c414340447@nixpkgs.nixlore.dev>
In-Reply-To: <45375@nixpkgs.nixlore.dev>
References: <45375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45375#issuecomment-414340447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45375&attempt_id=8fe42506-9e7f-4c56-9620-54441caafef4)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 27.69s
cleaning up
killing node2 (pid 631)
killing submit (pid 643)
killing node3 (pid 656)
killing control (pid 670)
killing node1 (pid 683)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/hf17fm6b1ddqlqw17hsr452cyanw1p2z-vm-test-run-slurm
```
