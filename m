From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross fixes for 18.09
Date: Sun, 14 Oct 2018 08:19:01 +0000
Message-ID: <48377.c429606028@nixpkgs.nixlore.dev>
In-Reply-To: <48377@nixpkgs.nixlore.dev>
References: <48377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48377#issuecomment-429606028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48377&attempt_id=58e638c0-8ce6-4124-9773-b87598f897a6)

Attempted: tests.boot-stage1

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 11.69s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/chzzxj1hc35v9im3yh36lv046z191zgz-vm-test-run-boot-stage1
```
