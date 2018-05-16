From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/statsd: refactor test
Date: Wed, 16 May 2018 16:02:31 +0000
Message-ID: <40554.c389573563@nixpkgs.nixlore.dev>
In-Reply-To: <40554@nixpkgs.nixlore.dev>
References: <40554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40554#issuecomment-389573563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40554&attempt_id=487ce588-fcc7-42fe-a8f4-88ed6effacc2)

Attempted: tests.statsd

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 14.21s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/z90dlkgm8mrp13qixhi36ym14lkkz9sy-vm-test-run-statsd
```
