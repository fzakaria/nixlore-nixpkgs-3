From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.5.0 -> 0.7.2
Date: Sat, 27 Oct 2018 00:31:19 +0000
Message-ID: <49201.c433575911@nixpkgs.nixlore.dev>
In-Reply-To: <49201@nixpkgs.nixlore.dev>
References: <49201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49201#issuecomment-433575911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49201&attempt_id=30a8adf3-ed80-4c7c-8f91-1b0177ad8441)

Attempted: tests.snapper

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 8.78s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/mxnvm58am34bcjy6ba51ar3cc4h2azj3-vm-test-run-snapper
```
