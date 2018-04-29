From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] nixos/tests/keymap: improve keymap tests
Date: Sun, 29 Apr 2018 09:36:43 +0000
Message-ID: <39670.c385238470@nixpkgs.nixlore.dev>
In-Reply-To: <39670@nixpkgs.nixlore.dev>
References: <39670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39670#issuecomment-385238470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39670&attempt_id=6bc3deaa-0e58-4b99-b5c2-d155e0ea21f1)

Attempted: tests.keymap.azerty

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 39.68s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/hhjsn61bg55xn5d80c8r3v5933q3l90p-vm-test-run-keymap-azerty
```
