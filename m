From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Thu, 28 Jun 2018 09:49:33 +0000
Message-ID: <42269.c400979220@nixpkgs.nixlore.dev>
In-Reply-To: <42269@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#issuecomment-400979220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42269&attempt_id=c13b0afa-8b74-4874-9138-56807499455e)

Attempted: tests.installer.zfsroot

Partial log (click to expand)
```
machine# [    6.627932] systemd-shutdown[1]: All loop devices detached.
machine# [    6.628714] systemd-shutdown[1]: Detaching DM devices.
machine# [    6.630723] ACPI: Preparing to enter system sleep state S5
machine# [    6.631594] reboot: Power down
collecting coverage data
syncing
test script finished in 468.35s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/q9mkir8x3i29ffy2j7xlnmah9m0md04y-vm-test-run-installer-zfs-root
```
