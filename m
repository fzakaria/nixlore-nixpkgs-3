From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.6 -> 0.33.8
Date: Fri, 02 Nov 2018 17:38:28 +0000
Message-ID: <49606.c435455312@nixpkgs.nixlore.dev>
In-Reply-To: <49606@nixpkgs.nixlore.dev>
References: <49606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49606#issuecomment-435455312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49606&attempt_id=c35a79f8-5697-4a91-ace0-b88f80e7f8cb)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serversqlite: exit status 0
serverpostgres: running command: sync
serverpostgres: exit status 0
test script finished in 64.98s
cleaning up
killing serversqlite (pid 597)
killing serverpostgres (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/w2m83n8smz3p6dvj0id9c8xqjvvp3jg8-vm-test-run-matrix-synapse
```
