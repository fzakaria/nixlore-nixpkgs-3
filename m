From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] nixos/tests/keymap: improve keymap tests
Date: Sun, 29 Apr 2018 09:37:03 +0000
Message-ID: <39670.c385238501@nixpkgs.nixlore.dev>
In-Reply-To: <39670@nixpkgs.nixlore.dev>
References: <39670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39670#issuecomment-385238501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39670&attempt_id=618f8387-4fb0-49eb-afda-b7b0aabeb2d8)

Attempted: tests.keymap.neo

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 38.72s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/r7p7v00q7099rs2f4za6pi8zgzbhhi33-vm-test-run-keymap-neo
```
