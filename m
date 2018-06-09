From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.30.0 -> 0.31.1
Date: Sat, 09 Jun 2018 09:45:39 +0000
Message-ID: <41728.c395955767@nixpkgs.nixlore.dev>
In-Reply-To: <41728@nixpkgs.nixlore.dev>
References: <41728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41728#issuecomment-395955767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41728&attempt_id=f12b467c-8ead-46c4-9e6b-7e727ac32463)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_postgres: exit status 0
server_sqlite: running command: sync
server_sqlite: exit status 0
test script finished in 59.30s
cleaning up
killing server_postgres (pid 593)
killing server_sqlite (pid 605)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/79szcnv0s4mylg5bbvnr529r6jmhk7x9-vm-test-run-matrix-synapse
```
