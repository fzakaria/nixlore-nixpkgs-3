From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fwupd:_1.1.0_=E2=86=92_1.1.1?=
Date: Wed, 15 Aug 2018 23:24:50 +0000
Message-ID: <45084.c413370878@nixpkgs.nixlore.dev>
In-Reply-To: <45084@nixpkgs.nixlore.dev>
References: <45084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45084#issuecomment-413370878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45084&attempt_id=91109bdf-5ac6-4a3e-9c4a-8d6ee345606e)

Attempted: tests.fwupd

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 9.40s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/q0yygjrlzxqdny5nxzjmdfss1cna0fv2-vm-test-run-fwupd
```
