From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: fix tests
Date: Mon, 17 Sep 2018 02:03:29 +0000
Message-ID: <46762.c421873009@nixpkgs.nixlore.dev>
In-Reply-To: <46762@nixpkgs.nixlore.dev>
References: <46762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46762#issuecomment-421873009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46762&attempt_id=5262a91e-edbd-4a5e-a107-bd5c17cb1356)

Attempted: tests.ostree

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 418.27s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/sq69zy9hhk68zs8zjybj9md66mdz65da-vm-test-run-ostree
```
