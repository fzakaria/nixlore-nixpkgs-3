From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix virtualType for network-interfaces-scripted
Date: Thu, 01 Feb 2018 10:34:30 +0000
Message-ID: <34442.c362225494@nixpkgs.nixlore.dev>
In-Reply-To: <34442@nixpkgs.nixlore.dev>
References: <34442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34442#issuecomment-362225494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34442&attempt_id=none)

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 123.26s
cleaning up
killing machine (pid 596)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-Virtual-Networking-Scripted.drv-0/vde1.ctl': Directory not empty
/nix/store/5656bxiic4x1s83wmpskin0khr0mzhv8-vm-test-run-Virtual-Networking-Scripted
```
