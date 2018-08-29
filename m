From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/i3wm: prevent non-deterministic failure
Date: Wed, 29 Aug 2018 17:15:16 +0000
Message-ID: <45759.c417032785@nixpkgs.nixlore.dev>
In-Reply-To: <45759@nixpkgs.nixlore.dev>
References: <45759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45759#issuecomment-417032785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45759&attempt_id=8545787e-d275-45a9-bfb0-99b4e7792ada)

Attempted: tests.i3wm

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 52.14s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/9m81lwhxs2i1r9kdwvcslwr6k74mj122-vm-test-run-i3wm
```
