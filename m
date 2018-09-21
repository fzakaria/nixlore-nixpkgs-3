From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk6Version 6.3.2 -> 6.4.1
Date: Fri, 21 Sep 2018 15:49:10 +0000
Message-ID: <47118.c423581457@nixpkgs.nixlore.dev>
In-Reply-To: <47118@nixpkgs.nixlore.dev>
References: <47118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47118#issuecomment-423581457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47118&attempt_id=f30c48f4-0ed6-4822-b2e4-ffe4cc3cab23)

Attempted: tests.elk.ELK-5, tests.elk.ELK-6

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 91.87s
cleaning up
killing one (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
error: build of '/nix/store/h8vbrrdi1rkfrfj0ki5pii0klfgmh9xn-vm-test-run-ELK-6.drv' failed
```
