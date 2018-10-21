From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munge: do not create unnecessary log dir
Date: Sun, 21 Oct 2018 19:14:22 +0000
Message-ID: <48791.c431695790@nixpkgs.nixlore.dev>
In-Reply-To: <48791@nixpkgs.nixlore.dev>
References: <48791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48791#issuecomment-431695790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48791&attempt_id=f2e6f774-9a4f-4e5c-9a85-17210cc8cb20)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 321.82s
cleaning up
killing node1 (pid 631)
killing control (pid 643)
killing node3 (pid 657)
killing node2 (pid 670)
killing submit (pid 683)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rki8bfq7cp40x8fxck8l25iskhkj2rkq-vm-test-run-slurm
```
