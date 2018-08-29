From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/i3wm: prevent non-deterministic failure
Date: Wed, 29 Aug 2018 17:15:06 +0000
Message-ID: <45759.c417032721@nixpkgs.nixlore.dev>
In-Reply-To: <45759@nixpkgs.nixlore.dev>
References: <45759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45759#issuecomment-417032721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45759&attempt_id=4d4ac1d9-7ee1-4b8a-8cca-ed60070e7f63)

Attempted: tests.i3wm

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 28.69s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/36h1mwpmh21aj6wa8sy9pv9mlk2h1kn6-vm-test-run-i3wm
```
