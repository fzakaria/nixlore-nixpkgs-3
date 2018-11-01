From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos stage-1: fix init existence test
Date: Thu, 01 Nov 2018 22:02:37 +0000
Message-ID: <49537.c435202450@nixpkgs.nixlore.dev>
In-Reply-To: <49537@nixpkgs.nixlore.dev>
References: <49537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49537#issuecomment-435202450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49537&attempt_id=22f2d90c-6981-4b3b-ba74-785105b5ed09)

Attempted: tests.boot, tests.boot-stage1

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 13.12s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/95yf32k1b1kwgmbnzdsbdd9fb3rkzy82-vm-test-run-boot-stage1
```
