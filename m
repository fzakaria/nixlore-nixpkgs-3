From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] nixos/tests/keymap: improve keymap tests
Date: Sun, 29 Apr 2018 09:35:48 +0000
Message-ID: <39670.c385238411@nixpkgs.nixlore.dev>
In-Reply-To: <39670@nixpkgs.nixlore.dev>
References: <39670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39670#issuecomment-385238411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39670&attempt_id=2ca15ca1-5533-495d-bc37-a048b3d70c29)

Attempted: tests.keymap.azerty

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 32.72s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/95v91dvljiw193cp3s6q3jp8zi58rq8p-vm-test-run-keymap-azerty
```
