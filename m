From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/slurm: Improve slurm configuration options and features.
Date: Sat, 02 Jun 2018 10:39:22 +0000
Message-ID: <41377.c394077379@nixpkgs.nixlore.dev>
In-Reply-To: <41377@nixpkgs.nixlore.dev>
References: <41377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41377#issuecomment-394077379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41377&attempt_id=1a6bcc3e-8c46-432d-b8b6-69a50592a6e7)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 74.89s
cleaning up
killing node3 (pid 593)
killing submit (pid 605)
killing control (pid 617)
killing node2 (pid 629)
killing node1 (pid 641)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/c9krbj32j6n2p6b6jwvknjfl52xmzjyb-vm-test-run-slurm
```
