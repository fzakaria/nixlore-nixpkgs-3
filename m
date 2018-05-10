From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/plotinus: fix non-deterministic failures
Date: Thu, 10 May 2018 07:33:30 +0000
Message-ID: <40239.c387976594@nixpkgs.nixlore.dev>
In-Reply-To: <40239@nixpkgs.nixlore.dev>
References: <40239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40239#issuecomment-387976594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40239&attempt_id=08792105-28f4-466e-86de-01b7de7d973d)

Attempted: tests.plotinus

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 50.35s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/8p745bbp2p4vmmjfn6cavwc8h3jww073-vm-test-run-plotinus
```
