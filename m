From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome3.gjs:_1.50.2_=E2=86=92_1.50.4?=
Date: Wed, 14 Feb 2018 22:09:45 +0000
Message-ID: <34979.c365761481@nixpkgs.nixlore.dev>
In-Reply-To: <34979@nixpkgs.nixlore.dev>
References: <34979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34979#issuecomment-365761481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34979&attempt_id=4bf2a5b6-fbf4-4dad-939a-dd39b1bf0902)

Partial log (click to expand)
```
machine: running command: test -e /sys/kernel/debug/gcov
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 39.67s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-gjs.drv-0/vde1.ctl': Directory not empty
```
