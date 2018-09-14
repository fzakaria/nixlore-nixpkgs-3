From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CodiMD: init at 1.2.0, add module & test
Date: Fri, 14 Sep 2018 20:00:03 +0000
Message-ID: <46655.c421468802@nixpkgs.nixlore.dev>
In-Reply-To: <46655@nixpkgs.nixlore.dev>
References: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655#issuecomment-421468802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46655&attempt_id=98131179-584b-4b36-8fd1-faa5f5c27f92)

Attempted: tests.codimd

Partial log (click to expand)
```
codimdSqlite: exit status 0
0 out of 2 tests succeeded
test script finished in 557.16s
cleaning up
killing codimdPostgres (pid 600)
killing codimdSqlite (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/99ssiwih6xsygzvpxqlkxwhk4dl5kl1w-vm-test-run-codimd.drv' failed with exit code 1
error: build of '/nix/store/99ssiwih6xsygzvpxqlkxwhk4dl5kl1w-vm-test-run-codimd.drv' failed
```
