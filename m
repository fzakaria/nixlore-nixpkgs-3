From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: set slurmd KillMode and add extraConfigPaths
Date: Thu, 22 Nov 2018 12:54:21 +0000
Message-ID: <50862.c441022111@nixpkgs.nixlore.dev>
In-Reply-To: <50862@nixpkgs.nixlore.dev>
References: <50862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50862#issuecomment-441022111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50862&attempt_id=dacd0273-5e91-4293-af7b-1edba8c68417)

Attempted: nixosTests.slurm

Partial log (click to expand)
```
cleaning up
killing dbd (pid 631)
killing submit (pid 643)
killing node2 (pid 657)
killing control (pid 670)
killing node3 (pid 683)
killing node1 (pid 696)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/5dfwrdvhps8ackbahkdskiy83g4nn1q9-vm-test-run-slurm
```
