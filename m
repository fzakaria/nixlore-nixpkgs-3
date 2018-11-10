From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.0.4 -> 2.0.5
Date: Sat, 10 Nov 2018 11:53:41 +0000
Message-ID: <50156.c437578663@nixpkgs.nixlore.dev>
In-Reply-To: <50156@nixpkgs.nixlore.dev>
References: <50156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50156#issuecomment-437578663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50156&attempt_id=7a1186aa-1008-4e11-9d00-b974049cd9ec)

Attempted: tests.installer.filesystemEncryptedWithKeyfile, tests.installer.luksroot

Partial log (click to expand)
```
machine# [   37.589598] systemd-shutdown[1]: Detaching DM devices.
machine# [   37.595130] ACPI: Preparing to enter system sleep state S5
machine# [   37.596464] reboot: Power down
collecting coverage data
syncing
test script finished in 459.10s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/r18ds4i4hpg84sshfjy8gxwlsj90fj5r-vm-test-run-installer-filesystemEncryptedWithKeyfile
/nix/store/5sf245nr2a5rm0z330l2mi80avxs8k60-vm-test-run-installer-luksroot
```
