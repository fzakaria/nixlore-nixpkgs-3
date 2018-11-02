From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.6 -> 0.33.8
Date: Fri, 02 Nov 2018 18:03:32 +0000
Message-ID: <49604.c435462218@nixpkgs.nixlore.dev>
In-Reply-To: <49604@nixpkgs.nixlore.dev>
References: <49604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49604#issuecomment-435462218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49604&attempt_id=86743100-86f6-4c55-9a70-16162cb18ef1)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serverpostgres: exit status 0
serversqlite: running command: sync
serversqlite: exit status 0
test script finished in 108.62s
cleaning up
killing serverpostgres (pid 631)
killing serversqlite (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/lihqnl62xdcvj6v6jvxykw77fah8ph74-vm-test-run-matrix-synapse
```
