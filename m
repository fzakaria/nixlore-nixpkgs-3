From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/matrix-synapse: fix test
Date: Fri, 24 Aug 2018 21:46:41 +0000
Message-ID: <45596.c415891035@nixpkgs.nixlore.dev>
In-Reply-To: <45596@nixpkgs.nixlore.dev>
References: <45596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45596#issuecomment-415891035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45596&attempt_id=9e64b342-0b7b-4ff7-841b-b6c4695371ba)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serverpostgres: exit status 0
serversqlite: running command: sync
serversqlite: exit status 0
test script finished in 116.25s
cleaning up
killing serverpostgres (pid 631)
killing serversqlite (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/lval0kd9pqq0j5jkmyr6mdzkqry739mw-vm-test-run-matrix-synapse
```
