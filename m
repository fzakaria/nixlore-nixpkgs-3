From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mysqlbackup: fix non-deterministic failure
Date: Thu, 10 May 2018 08:53:41 +0000
Message-ID: <40258.c387994929@nixpkgs.nixlore.dev>
In-Reply-To: <40258@nixpkgs.nixlore.dev>
References: <40258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40258#issuecomment-387994929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40258&attempt_id=91e3ec0f-e7e7-4cd5-b4e2-0a1c2bfa336b)

Attempted: tests.mysqlBackup

Partial log (click to expand)
```
master: exit status 1
syncing
master: running command: sync
master: exit status 0
test script finished in 25.43s
cleaning up
killing master (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/dy4xkwa79864m5s80x58i22x6c32v1lw-vm-test-run-mysql-backup
```
