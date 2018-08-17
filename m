From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] gnome3.gdm: fix CVE-2018-14424
Date: Fri, 17 Aug 2018 08:52:10 +0000
Message-ID: <45208.c413801397@nixpkgs.nixlore.dev>
In-Reply-To: <45208@nixpkgs.nixlore.dev>
References: <45208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45208#issuecomment-413801397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45208&attempt_id=02339a3d-d13f-4928-9896-0e5a5238ee99)

Attempted: tests.gnome3-gdm

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 72.06s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gjiyn280j6mxvf2nmhb3a1mq49v715r2-vm-test-run-gnome3-gdm
```
