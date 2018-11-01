From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos stage-1: fix init existence test
Date: Thu, 01 Nov 2018 21:35:32 +0000
Message-ID: <49537.c435195537@nixpkgs.nixlore.dev>
In-Reply-To: <49537@nixpkgs.nixlore.dev>
References: <49537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49537#issuecomment-435195537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49537&attempt_id=85b25f3f-5603-44f2-9d9e-97f05e3fec67)

Attempted: tests.boot, tests.boot-stage1

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 12.29s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/bxnr3695v6pkc753iym2rysg91jmb3bq-vm-test-run-boot-stage1
```
