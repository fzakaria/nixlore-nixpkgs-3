From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: use systemd.tmpfiles
Date: Mon, 17 Sep 2018 08:54:39 +0000
Message-ID: <46734.c421933216@nixpkgs.nixlore.dev>
In-Reply-To: <46734@nixpkgs.nixlore.dev>
References: <46734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46734#issuecomment-421933216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46734&attempt_id=29c5c22b-333e-41fe-bcac-bfa7554b5b5a)

Attempted: tests.gnome3

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 59.02s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/igiarq24l7xws3ckkpkgzp5ag9y0b7f8-vm-test-run-gnome3
```
