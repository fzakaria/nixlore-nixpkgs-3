From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos mysql: make start-up more robust
Date: Thu, 24 May 2018 15:12:07 +0000
Message-ID: <41010.c391751157@nixpkgs.nixlore.dev>
In-Reply-To: <41010@nixpkgs.nixlore.dev>
References: <41010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41010#issuecomment-391751157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41010&attempt_id=d745c637-3eab-4cfd-8ffd-bc2553392f2c)

Attempted: tests.mysql

Partial log (click to expand)
```
master: exit status 1
syncing
master: running command: sync
master: exit status 0
test script finished in 24.79s
cleaning up
killing master (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/xgwjl0jg1yyyz1ypfjv3nslx1y1xnyxh-vm-test-run-mysql
```
