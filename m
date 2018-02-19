From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: labels part 2
Date: Mon, 19 Feb 2018 14:45:01 +0000
Message-ID: <34795.c366713521@nixpkgs.nixlore.dev>
In-Reply-To: <34795@nixpkgs.nixlore.dev>
References: <34795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34795#issuecomment-366713521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34795&attempt_id=648f0207-f46f-494f-8d33-2de7c3918746)

Partial log (click to expand)
```
machine# [    3.702126] systemd-shutdown[1]: All loop devices detached.
machine# [    3.702526] systemd-shutdown[1]: Detaching DM devices.
machine# [    3.704226] ACPI: Preparing to enter system sleep state S5
machine# [    3.704718] reboot: Power down
collecting coverage data
syncing
test script finished in 659.18s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/nd2c6cawgmffffqwk6yawmrlicdfn5lk-vm-test-run-installer-simple
```
