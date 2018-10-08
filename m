From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codimd: update patch and fix test
Date: Mon, 08 Oct 2018 21:28:06 +0000
Message-ID: <48075.c427984920@nixpkgs.nixlore.dev>
In-Reply-To: <48075@nixpkgs.nixlore.dev>
References: <48075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48075#issuecomment-427984920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48075&attempt_id=354c9f0e-2a0d-4c12-88e6-4cf056a6cab3)

Attempted: tests.codimd

Partial log (click to expand)
```
codimdPostgres: exit status 0
0 out of 2 tests succeeded
test script finished in 1853.14s
cleaning up
killing codimdSqlite (pid 631)
killing codimdPostgres (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/zchyqkb2l62rqm9wi5a4z5j1rfwm6qvb-vm-test-run-codimd.drv' failed with exit code 1
error: build of '/nix/store/zchyqkb2l62rqm9wi5a4z5j1rfwm6qvb-vm-test-run-codimd.drv' failed
```
