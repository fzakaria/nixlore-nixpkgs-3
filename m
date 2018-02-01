From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix virtualType for network-interfaces-scripted
Date: Thu, 01 Feb 2018 10:33:07 +0000
Message-ID: <34442.c362225141@nixpkgs.nixlore.dev>
In-Reply-To: <34442@nixpkgs.nixlore.dev>
References: <34442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34442#issuecomment-362225141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34442&attempt_id=none)

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 16.48s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/p6i9wjv6dvinlm16x2akw00vyjdaf63k-vm-test-run-Virtual-Networking-Scripted
```
