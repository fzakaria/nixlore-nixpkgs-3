From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: Don't explicitly mknod /dev/vda*
Date: Thu, 16 Aug 2018 11:07:59 +0000
Message-ID: <44938.c413508433@nixpkgs.nixlore.dev>
In-Reply-To: <44938@nixpkgs.nixlore.dev>
References: <44938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44938#issuecomment-413508433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44938&attempt_id=5d63e398-4641-4d52-949e-8f283e929159)

Attempted: tests.simple

Partial log (click to expand)
```
machine# [    5.977875] systemd-shutdown[1]: Detaching DM devices.
machine# [    5.981175] ACPI: Preparing to enter system sleep state S5
machine# [    5.982053] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
test script finished in 7.07s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/b8xnwj1niiz3bd1c1c6vzc78r0zbf6hr-vm-test-run-simple
```
