From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munge: do not create unnecessary log dir
Date: Sun, 21 Oct 2018 19:09:39 +0000
Message-ID: <48791.c431695431@nixpkgs.nixlore.dev>
In-Reply-To: <48791@nixpkgs.nixlore.dev>
References: <48791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48791#issuecomment-431695431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48791&attempt_id=72baf7aa-05a9-4eca-98fa-d47b6e70dd9f)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 36.02s
cleaning up
killing node3 (pid 597)
killing submit (pid 609)
killing control (pid 621)
killing node2 (pid 633)
killing node1 (pid 645)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/1fr5ziln51nm9v796kjms6jlv4g9bvcb-vm-test-run-slurm
```
