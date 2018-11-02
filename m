From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.6 -> 0.33.8
Date: Fri, 02 Nov 2018 17:38:40 +0000
Message-ID: <49604.c435455349@nixpkgs.nixlore.dev>
In-Reply-To: <49604@nixpkgs.nixlore.dev>
References: <49604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49604#issuecomment-435455349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49604&attempt_id=f2c9e124-5757-40e0-8f23-2ae8d68d519e)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serverpostgres: exit status 0
serversqlite: running command: sync
serversqlite: exit status 0
test script finished in 133.72s
cleaning up
killing serverpostgres (pid 597)
killing serversqlite (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rjmrn8c61asvm7r3s85sxs8j26bgn9c3-vm-test-run-matrix-synapse
```
