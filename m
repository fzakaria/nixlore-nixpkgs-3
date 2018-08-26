From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/matrix-synapse: fix test
Date: Sun, 26 Aug 2018 08:38:13 +0000
Message-ID: <45596.c416023155@nixpkgs.nixlore.dev>
In-Reply-To: <45596@nixpkgs.nixlore.dev>
References: <45596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45596#issuecomment-416023155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45596&attempt_id=83d18c21-c16c-4406-ad58-7bbca1439c0d)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serversqlite: exit status 0
serverpostgres: running command: sync
serverpostgres: exit status 0
test script finished in 136.13s
cleaning up
killing serversqlite (pid 597)
killing serverpostgres (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/sk67p4bnapwib9ifzhcv78drjfwg9282-vm-test-run-matrix-synapse
```
