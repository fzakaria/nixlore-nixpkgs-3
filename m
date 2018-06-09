From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gnome3: switch to lightdm
Date: Sat, 09 Jun 2018 17:18:50 +0000
Message-ID: <41742.c395985155@nixpkgs.nixlore.dev>
In-Reply-To: <41742@nixpkgs.nixlore.dev>
References: <41742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41742#issuecomment-395985155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41742&attempt_id=93df526d-10d7-4a2d-ab53-bed897e016bc)

Attempted: tests.gnome3

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 50.35s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/q5krfrgbsksibig9i3knasl9kzbm2xxm-vm-test-run-gnome3
```
