From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.6 -> 0.33.8
Date: Fri, 02 Nov 2018 17:39:28 +0000
Message-ID: <49606.c435455546@nixpkgs.nixlore.dev>
In-Reply-To: <49606@nixpkgs.nixlore.dev>
References: <49606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49606#issuecomment-435455546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49606&attempt_id=dc7da251-596e-43cc-b79c-ee504707ede1)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serversqlite: exit status 0
serverpostgres: running command: sync
serverpostgres: exit status 0
test script finished in 150.95s
cleaning up
killing serversqlite (pid 631)
killing serverpostgres (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/39xapb5bk86v5b304b2rwg5ziad08a6f-vm-test-run-matrix-synapse
```
