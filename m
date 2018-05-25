From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: matrix-synapse: 0.28.1 -> 0.30.0
Date: Fri, 25 May 2018 11:48:06 +0000
Message-ID: <41075.c392028824@nixpkgs.nixlore.dev>
In-Reply-To: <41075@nixpkgs.nixlore.dev>
References: <41075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41075#issuecomment-392028824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41075&attempt_id=4d87480f-09b0-418c-a170-61e05168d7d7)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_postgres: exit status 0
server_sqlite: running command: sync
server_sqlite: exit status 0
test script finished in 102.10s
cleaning up
killing server_postgres (pid 627)
killing server_sqlite (pid 639)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/b0hp32rj4rb41c0ky9c2pgaq3l8s0yrz-vm-test-run-matrix-synapse
```
