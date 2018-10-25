From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.1.1 -> 18.08.3.1
Date: Thu, 25 Oct 2018 22:01:15 +0000
Message-ID: <49121.c433220637@nixpkgs.nixlore.dev>
In-Reply-To: <49121@nixpkgs.nixlore.dev>
References: <49121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49121#issuecomment-433220637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49121&attempt_id=f883288c-ec78-48c6-bd2f-f6b3542d6fc4)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 226.55s
cleaning up
killing control (pid 631)
killing submit (pid 643)
killing node2 (pid 657)
killing node3 (pid 670)
killing node1 (pid 683)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/cabc51v5g8rc1jvvaxhf20d3pg5mrnks-vm-test-run-slurm
```
