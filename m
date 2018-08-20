From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.7 -> 17.11.9-2
Date: Mon, 20 Aug 2018 13:01:36 +0000
Message-ID: <45375.c414308433@nixpkgs.nixlore.dev>
In-Reply-To: <45375@nixpkgs.nixlore.dev>
References: <45375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45375#issuecomment-414308433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45375&attempt_id=a091d4a8-8bc9-42b1-a7b7-025f0de0aae7)

Attempted: tests.slurm

Partial log (click to expand)
```
cleaning up
killing node1 (pid 600)
killing node2 (pid 612)
killing control (pid 624)
killing submit (pid 636)
killing node3 (pid 648)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/v9di1ybf6h1pcxvgfrmhahp775pmy2n1-vm-test-run-slurm.drv' failed with exit code 4
error: build of '/nix/store/v9di1ybf6h1pcxvgfrmhahp775pmy2n1-vm-test-run-slurm.drv' failed
```
