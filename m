From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gdm: 2.28.2 -> 2.28.3
Date: Fri, 17 Aug 2018 08:01:54 +0000
Message-ID: <45207.c413789587@nixpkgs.nixlore.dev>
In-Reply-To: <45207@nixpkgs.nixlore.dev>
References: <45207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45207#issuecomment-413789587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45207&attempt_id=ef51be01-56c4-4eab-a6be-0a182afcf2a8)

Attempted: tests.gnome3-gdm

Partial log (click to expand)
```
machine: running command: sync
machine# [  283.639042] rtkit-daemon[1055]: Successfully made thread 1054 of process 1054 (/nix/store/vs5hzkqgcxwwy76rcc66027w9cln6a7w-pulseaudio-12.2/bin/pulseaudio) owned by 'alice' high priority at nice level -11.
machine# [  283.672359] rtkit-daemon[1055]: Supervising 1 threads of 1 processes of 1 users.
machine: exit status 0
test script finished in 288.03s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/cmbvqam3gy16ffklr6hs7c8m403764wh-vm-test-run-gnome3-gdm
```
