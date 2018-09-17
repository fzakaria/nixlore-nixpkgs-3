From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 14:00:18 +0000
Message-ID: <46769.c422028171@nixpkgs.nixlore.dev>
In-Reply-To: <46769@nixpkgs.nixlore.dev>
References: <46769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769#issuecomment-422028171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46769&attempt_id=cde4963f-c6fd-4ca1-82bd-c8d8d9c90366)

Attempted: tests.installer.grub1

Partial log (click to expand)
```
machine# [   14.813833] sd 0:0:0:0: [sda] Synchronizing SCSI cache
machine# [   14.814766] sd 0:0:0:0: [sda] Stopping disk
machine# [   14.815788] ACPI: Preparing to enter system sleep state S5
machine# [   14.816610] reboot: Power down
collecting coverage data
syncing
test script finished in 418.41s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/3xswvllgxqss6k3ccp66xj4428fkamy9-vm-test-run-installer-grub1
```
