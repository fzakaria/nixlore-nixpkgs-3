From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: prepare for python3 switch
Date: Wed, 07 Nov 2018 09:13:45 +0000
Message-ID: <49858.c436556122@nixpkgs.nixlore.dev>
In-Reply-To: <49858@nixpkgs.nixlore.dev>
References: <49858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49858#issuecomment-436556122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49858&attempt_id=dde84842-05ee-47d1-8fbc-b8dbf007a608)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serversqlite: exit status 0
serverpostgres: running command: sync
serverpostgres: exit status 0
test script finished in 409.63s
cleaning up
killing serversqlite (pid 631)
killing serverpostgres (pid 644)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/9k2k916kfd17n3nfn9g54803cqvn0523-vm-test-run-matrix-synapse
```
