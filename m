From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/hound: fix non-deterministic failure
Date: Fri, 21 Sep 2018 20:45:03 +0000
Message-ID: <47152.c423665324@nixpkgs.nixlore.dev>
In-Reply-To: <47152@nixpkgs.nixlore.dev>
References: <47152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47152#issuecomment-423665324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47152&attempt_id=0b37f954-4fae-4edd-b71c-6a0fcbb7f5ae)

Attempted: tests.hound

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 20.62s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/i2gpg19kdarmad41as09by2lxzpkkxpr-vm-test-run-hound
```
