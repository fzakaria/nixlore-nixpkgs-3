From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add consoleMode option
Date: Tue, 03 Jul 2018 13:18:02 +0000
Message-ID: <42877.c402153895@nixpkgs.nixlore.dev>
In-Reply-To: <42877@nixpkgs.nixlore.dev>
References: <42877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42877#issuecomment-402153895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42877&attempt_id=aa0e8110-60ca-4cb4-a60b-727657e0c0e3)

Attempted: tests.installer.simpleUefiSystemdBoot

Partial log (click to expand)
```
machine# [    7.510805] systemd-shutdown[1]: All loop devices detached.
machine# [    7.511324] systemd-shutdown[1]: Detaching DM devices.
machine# [    7.514048] ACPI: Preparing to enter system sleep state S5
machine# [    7.514553] reboot: Power down
collecting coverage data
syncing
test script finished in 368.15s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/9g7i8j0c8isrxkj1h9fq8l7x17iswybm-vm-test-run-installer-simpleUefiSystemdBoot
```
