From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome3.gjs:_1.50.2_=E2=86=92_1.50.4?=
Date: Wed, 14 Feb 2018 22:23:17 +0000
Message-ID: <34979.c365764901@nixpkgs.nixlore.dev>
In-Reply-To: <34979@nixpkgs.nixlore.dev>
References: <34979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34979#issuecomment-365764901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34979&attempt_id=f54f9f90-a5b6-4955-af0e-84ee84062d87)

Partial log (click to expand)
```
machine: running command: journalctl -b SYSLOG_IDENTIFIER=systemd | grep 'session opened'
machine: exit status 1
error: action timed out after -1 seconds at /nix/store/v7jwf7qr8mwq2b11mcx203vjs52np4nc-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
action timed out after -1 seconds at /nix/store/v7jwf7qr8mwq2b11mcx203vjs52np4nc-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 227, <__ANONIO__> line 901.
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/0jm43xc075hn4ggrcw87drvbh6x9s490-vm-test-run-gjs.drv' failed with exit code 255
error: build of '/nix/store/0jm43xc075hn4ggrcw87drvbh6x9s490-vm-test-run-gjs.drv' failed
```
