From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Fri, 10 Aug 2018 10:28:34 +0000
Message-ID: <44556.c412043890@nixpkgs.nixlore.dev>
In-Reply-To: <44556@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#issuecomment-412043890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44556&attempt_id=e58fb585-f09f-4941-8f14-4dadb8ef18b6)

Attempted: tests.certmgr.systemd, tests.certmgr.command

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
test script finished in 180.68s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/kpscp4py6bq4b5ivy8vak1ignaq2zx3i-vm-test-run-certmgr-systemd
/nix/store/n9p88lj8l3wrbp8hggmga216dgw726h2-vm-test-run-certmgr-command
```
