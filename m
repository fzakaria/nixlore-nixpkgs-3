From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.26.0 -> 0.26.1
Date: Sun, 18 Mar 2018 14:25:34 +0000
Message-ID: <37159.c374003348@nixpkgs.nixlore.dev>
In-Reply-To: <37159@nixpkgs.nixlore.dev>
References: <37159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37159#issuecomment-374003348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37159&attempt_id=0dbe7269-54a6-4e98-8243-bda608e7aedc)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_postgres: exit status 0
server_sqlite: running command: sync
server_sqlite: exit status 0
test script finished in 96.86s
cleaning up
killing server_postgres (pid 593)
killing server_sqlite (pid 604)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/n11788z4l8lrqbxg107m8lwz835ma5m1-vm-test-run-matrix-synapse
```
