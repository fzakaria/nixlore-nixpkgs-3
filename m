From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Tue, 23 Oct 2018 12:16:16 +0000
Message-ID: <48695.c432222141@nixpkgs.nixlore.dev>
In-Reply-To: <48695@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#issuecomment-432222141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48695&attempt_id=5a67c81c-3541-439e-a681-e2209c3e2cb6)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serverpostgres: running command: sync
serverpostgres# [  177.583488] synapse[1028]: synapse.metrics: [] Collecting gc 1
serverpostgres: exit status 0
test script finished in 178.94s
cleaning up
killing serversqlite (pid 631)
killing serverpostgres (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/q5d77flbzhvrh2xy2r5j995d19yipyql-vm-test-run-matrix-synapse
```
