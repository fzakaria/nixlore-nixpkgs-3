From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] matrix-synapse: 0.30.0 -> 0.31.2
Date: Thu, 14 Jun 2018 17:26:19 +0000
Message-ID: <42029.c397374587@nixpkgs.nixlore.dev>
In-Reply-To: <42029@nixpkgs.nixlore.dev>
References: <42029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42029#issuecomment-397374587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42029&attempt_id=d5e783b8-c924-4055-b12c-6ec421d0a1f6)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_postgres: exit status 0
server_sqlite: running command: sync
server_sqlite: exit status 0
test script finished in 36.25s
cleaning up
killing server_postgres (pid 593)
killing server_sqlite (pid 604)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/2adk7nrr6fjfjvyjs0ilvfbwi1zc4r8w-vm-test-run-matrix-synapse
```
