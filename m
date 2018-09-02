From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sun, 02 Sep 2018 01:03:42 +0000
Message-ID: <45925.c417897669@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-417897669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=206e1303-4f28-4df3-8b64-35a12b389b62)

Attempted: tests.slurm

Partial log (click to expand)
```
3 out of 3 tests succeeded
test script finished in 14.35s
cleaning up
killing node2 (pid 600)
killing node1 (pid 612)
killing submit (pid 624)
killing node3 (pid 636)
killing control (pid 648)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```
