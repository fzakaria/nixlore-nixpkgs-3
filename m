From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/codimd: fix non-deterministic failure
Date: Sat, 22 Sep 2018 18:04:45 +0000
Message-ID: <47179.c423762464@nixpkgs.nixlore.dev>
In-Reply-To: <47179@nixpkgs.nixlore.dev>
References: <47179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47179#issuecomment-423762464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47179&attempt_id=a3f5f06f-5ed2-4419-9bd2-9ab31416b850)

Attempted: tests.codimd

Partial log (click to expand)
```
codimdPostgres: running command: sync
codimdPostgres: exit status 0
2 out of 2 tests succeeded
test script finished in 62.56s
cleaning up
killing codimdSqlite (pid 597)
killing codimdPostgres (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vjbdcd1a34xj1qbwpvzbvhxjcardwdsx-vm-test-run-codimd
```
