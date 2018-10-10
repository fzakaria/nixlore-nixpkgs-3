From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-contacts: fix compile failure due to clutter-gtk change
Date: Wed, 10 Oct 2018 20:46:05 +0000
Message-ID: <48135.c428725458@nixpkgs.nixlore.dev>
In-Reply-To: <48135@nixpkgs.nixlore.dev>
References: <48135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48135#issuecomment-428725458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48135&attempt_id=9e9af5f0-4a7b-4f83-b271-40f3b15d77e9)

Attempted: tests.gnome3

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 783.20s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/20mx3lzsd93qkvwa0yq1qbpcpk2wzwcs-vm-test-run-gnome3
```
