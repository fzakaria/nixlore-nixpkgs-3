From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking.virtual: prevent non-deterministic failure
Date: Thu, 20 Sep 2018 11:08:19 +0000
Message-ID: <46949.c423143445@nixpkgs.nixlore.dev>
In-Reply-To: <46949@nixpkgs.nixlore.dev>
References: <46949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46949#issuecomment-423143445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46949&attempt_id=90653db7-9e0f-4e4a-acfa-2726d3a300df)

Attempted: tests.networking.scripted.virtual

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 28.02s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/digs1pc8lnny9qd76hnsk73s52mr8fqj-vm-test-run-Virtual-Networking-Scripted
```
