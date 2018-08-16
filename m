From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] qemu: 2.11.1 -> 2.11.2
Date: Thu, 16 Aug 2018 20:33:17 +0000
Message-ID: <45136.c413675740@nixpkgs.nixlore.dev>
In-Reply-To: <45136@nixpkgs.nixlore.dev>
References: <45136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45136#issuecomment-413675740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45136&attempt_id=67e83191-97d9-435b-b4bc-3161343bdab6)

Attempted: tests.simple

Partial log (click to expand)
```
machine# [  132.909667] systemd-shutdown[1]: Detaching DM devices.
machine# [  132.950853] ACPI: Preparing to enter system sleep state S5
machine# [  132.954492] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
test script finished in 136.97s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/8vwpigspygbazxg8w0392bmwjdngirha-vm-test-run-simple
```
