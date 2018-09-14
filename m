From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CodiMD: init at 1.2.0, add module & test
Date: Fri, 14 Sep 2018 20:31:14 +0000
Message-ID: <46655.c421476093@nixpkgs.nixlore.dev>
In-Reply-To: <46655@nixpkgs.nixlore.dev>
References: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655#issuecomment-421476093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46655&attempt_id=af8a7c61-0f1d-492e-b2ce-953a54a04a93)

Attempted: tests.codimd

Partial log (click to expand)
```
codimdPostgres: running command: sync
codimdPostgres: exit status 0
2 out of 2 tests succeeded
test script finished in 27.86s
cleaning up
killing codimdSqlite (pid 597)
killing codimdPostgres (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/jyjlnf316bl52rl3hmvria01mdwpiw96-vm-test-run-codimd
```
