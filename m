From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] nixos/tests/keymap: improve keymap tests
Date: Sun, 29 Apr 2018 09:37:29 +0000
Message-ID: <39670.c385238541@nixpkgs.nixlore.dev>
In-Reply-To: <39670@nixpkgs.nixlore.dev>
References: <39670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39670#issuecomment-385238541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39670&attempt_id=b530529c-f1c8-4bec-85ba-8b60c778828b)

Attempted: tests.keymap.neo

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 30.37s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/hliz3r86hxfjn7w7si37a2n5gsf6ii7b-vm-test-run-keymap-neo
```
