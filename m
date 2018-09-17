From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: fix tests
Date: Mon, 17 Sep 2018 02:16:15 +0000
Message-ID: <46762.c421874727@nixpkgs.nixlore.dev>
In-Reply-To: <46762@nixpkgs.nixlore.dev>
References: <46762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46762#issuecomment-421874727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46762&attempt_id=f19580ae-d847-4c89-a92a-d03ad8b339a1)

Attempted: tests.ostree

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 1151.90s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/sryrzx3qp9yqlmi2y4zaai20j3gnq26a-vm-test-run-ostree
```
