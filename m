From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfssl: Add new module for cfssl
Date: Thu, 26 Jul 2018 16:43:02 +0000
Message-ID: <44127.c408160194@nixpkgs.nixlore.dev>
In-Reply-To: <44127@nixpkgs.nixlore.dev>
References: <44127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44127#issuecomment-408160194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44127&attempt_id=7f49a0fe-2e2f-4a47-bee7-c3c2af0fe71a)

Attempted: tests.cfssl

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 12.46s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/8gklc39jal58cfjhzqb7qx6v0xgg1hxn-vm-test-run-cfssl
```
