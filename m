From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: provide user feedback when nixos install begins.
Date: Sat, 03 Nov 2018 13:30:14 +0000
Message-ID: <49688.c435588130@nixpkgs.nixlore.dev>
In-Reply-To: <49688@nixpkgs.nixlore.dev>
References: <49688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49688#issuecomment-435588130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49688&attempt_id=0d02f5ea-d0fa-4cd8-8eb9-5671c2972ba8)

Attempted: tests.installer.simple

Partial log (click to expand)
```
machine# [   19.177121] systemd-shutdown[1]: All loop devices detached.
machine# [   19.179638] systemd-shutdown[1]: Detaching DM devices.
machine# [   19.189794] ACPI: Preparing to enter system sleep state S5
machine# [   19.192428] reboot: Power down
collecting coverage data
syncing
test script finished in 1021.00s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/ifbs5rp3crv329lnqxd7phrjmv0xi92y-vm-test-run-installer-simple
```
