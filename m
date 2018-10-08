From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codimd: update patch and fix test
Date: Mon, 08 Oct 2018 21:11:51 +0000
Message-ID: <48075.c427980675@nixpkgs.nixlore.dev>
In-Reply-To: <48075@nixpkgs.nixlore.dev>
References: <48075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48075#issuecomment-427980675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48075&attempt_id=8d16ca84-0986-453c-aabf-283ddeda8c62)

Attempted: tests.codimd

Partial log (click to expand)
```
codimdSqlite: running command: sync
codimdSqlite: exit status 0
2 out of 2 tests succeeded
test script finished in 27.34s
cleaning up
killing codimdPostgres (pid 600)
killing codimdSqlite (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/k6j6ijvkvdjxx28c7axx59swv6557lvl-vm-test-run-codimd
```
