From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: set slurmd KillMode and add extraConfigPaths
Date: Thu, 22 Nov 2018 12:48:08 +0000
Message-ID: <50862.c441020622@nixpkgs.nixlore.dev>
In-Reply-To: <50862@nixpkgs.nixlore.dev>
References: <50862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50862#issuecomment-441020622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50862&attempt_id=6cba3eb6-1bd7-4155-a1c8-59d0afcc3aa7)

Attempted: nixosTests.slurm

Partial log (click to expand)
```
cleaning up
killing node3 (pid 631)
killing submit (pid 643)
killing node2 (pid 657)
killing node1 (pid 670)
killing dbd (pid 683)
killing control (pid 696)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/bmmi3r6d1pl94z20na2xx2nldq49f2jb-vm-test-run-slurm
```
