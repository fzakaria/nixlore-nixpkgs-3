From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: add extraConfig option
Date: Mon, 01 Oct 2018 22:34:04 +0000
Message-ID: <47630.c426086593@nixpkgs.nixlore.dev>
In-Reply-To: <47630@nixpkgs.nixlore.dev>
References: <47630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47630#issuecomment-426086593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47630&attempt_id=9d3b1686-f0ad-477d-be02-975a81235b7e)

Attempted: tests.gnome3

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 48.80s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/xmghd2511ixszhn75z5m0hq16pfy00p1-vm-test-run-gnome3
```
