From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.5.0 -> 0.7.2
Date: Sat, 27 Oct 2018 00:17:17 +0000
Message-ID: <49201.c433574551@nixpkgs.nixlore.dev>
In-Reply-To: <49201@nixpkgs.nixlore.dev>
References: <49201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49201#issuecomment-433574551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49201&attempt_id=74cfa976-1c81-42e1-8bfe-9cad8adf450d)

Attempted: tests.snapper

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 13.55s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/iaj806d7m8jsrcbsl1kdgb3xp5hbffks-vm-test-run-snapper
```
