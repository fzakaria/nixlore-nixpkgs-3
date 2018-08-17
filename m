From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] qemu: 2.11.1 -> 2.11.2
Date: Fri, 17 Aug 2018 06:50:05 +0000
Message-ID: <45136.c413774470@nixpkgs.nixlore.dev>
In-Reply-To: <45136@nixpkgs.nixlore.dev>
References: <45136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45136#issuecomment-413774470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45136&attempt_id=28e2a85e-437b-443f-87c1-4885f950d5f7)

Attempted: tests.simple

Partial log (click to expand)
```
machine# [   20.170814] systemd-shutdown[1]: All loop devices detached.
machine# [   20.175194] systemd-shutdown[1]: Detaching DM devices.
machine# [   20.200498] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
test script finished in 20.97s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/wnlayizdqbl9lcw75m2519k1w4swwzra-vm-test-run-simple
```
