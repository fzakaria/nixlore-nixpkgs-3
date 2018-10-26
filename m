From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.1.1 -> 18.08.3.1
Date: Fri, 26 Oct 2018 08:51:15 +0000
Message-ID: <49137.c433336471@nixpkgs.nixlore.dev>
In-Reply-To: <49137@nixpkgs.nixlore.dev>
References: <49137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49137#issuecomment-433336471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49137&attempt_id=5da4e5f4-fa81-4b39-8c3e-809934f44d9f)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 63.11s
cleaning up
killing node3 (pid 597)
killing node2 (pid 609)
killing node1 (pid 621)
killing control (pid 633)
killing submit (pid 645)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/wmk33rwpldkdjyyxnzsl37s7p2pqzwfg-vm-test-run-slurm
```
