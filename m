From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.28.1 -> 0.30.0
Date: Thu, 24 May 2018 17:30:41 +0000
Message-ID: <41036.c391796535@nixpkgs.nixlore.dev>
In-Reply-To: <41036@nixpkgs.nixlore.dev>
References: <41036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41036#issuecomment-391796535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41036&attempt_id=07747d07-264f-40be-a300-759b543ced7b)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_postgres: exit status 0
server_sqlite: running command: sync
server_sqlite: exit status 0
test script finished in 54.27s
cleaning up
killing server_postgres (pid 593)
killing server_sqlite (pid 605)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/dvnacnm4ws18gjasis9ajhhqn8rfmksa-vm-test-run-matrix-synapse
```
