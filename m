From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] qemu: 2.11.1 -> 2.11.2
Date: Fri, 17 Aug 2018 06:38:10 +0000
Message-ID: <45136.c413772442@nixpkgs.nixlore.dev>
In-Reply-To: <45136@nixpkgs.nixlore.dev>
References: <45136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45136#issuecomment-413772442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45136&attempt_id=a3aa3a89-2b68-4587-8d10-1460e098b655)

Attempted: tests.simple

Partial log (click to expand)
```
machine# [    6.246662] systemd-shutdown[1]: Detaching DM devices.
machine# [    6.249725] ACPI: Preparing to enter system sleep state S5
machine# [    6.250530] reboot: Power down
vde_switch: EOF data port: Interrupted system call
/nix/store/6n7mb5a3g06dqb2kdh54m5nbmvb9gnlz-vm-test-run-simple
collecting coverage data
syncing
test script finished in 7.19s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
```
