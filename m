From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cryptsetup: 2.0.2 -> 2.0.3. Also, add upstream libressl-2.7 patch.
Date: Mon, 09 Jul 2018 22:00:05 +0000
Message-ID: <42200.c403634047@nixpkgs.nixlore.dev>
In-Reply-To: <42200@nixpkgs.nixlore.dev>
References: <42200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42200#issuecomment-403634047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42200&attempt_id=5f0583f6-c85f-4ed3-a218-cb15ac9781ae)

Attempted: tests.installer.luksroot

Partial log (click to expand)
```
machine# [   40.352380] systemd-shutdown[1]: All loop devices detached.
machine# [   40.356723] systemd-shutdown[1]: Detaching DM devices.
machine# [   40.370717] ACPI: Preparing to enter system sleep state S5
machine# [   40.375575] reboot: Power down
collecting coverage data
syncing
test script finished in 1117.53s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/rdgz2k68mzvwjdakgr4gxkzpsy4jlf3v-vm-test-run-installer-luksroot
```
