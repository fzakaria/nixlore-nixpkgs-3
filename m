From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.31.1 -> 0.31.2
Date: Thu, 14 Jun 2018 17:24:19 +0000
Message-ID: <42028.c397374010@nixpkgs.nixlore.dev>
In-Reply-To: <42028@nixpkgs.nixlore.dev>
References: <42028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42028#issuecomment-397374010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42028&attempt_id=fac46b1a-f989-475f-97d6-3e3d09d93671)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_postgres: exit status 0
server_sqlite: running command: sync
server_sqlite: exit status 0
test script finished in 107.24s
cleaning up
killing server_postgres (pid 627)
killing server_sqlite (pid 640)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/yyzv27rjykb9c5kppa67pc53i3ajc0fw-vm-test-run-matrix-synapse
```
