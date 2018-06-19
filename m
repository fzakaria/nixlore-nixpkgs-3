From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Grub: default is signed int. Fixes #42152
Date: Tue, 19 Jun 2018 09:45:29 +0000
Message-ID: <42211.c398340774@nixpkgs.nixlore.dev>
In-Reply-To: <42211@nixpkgs.nixlore.dev>
References: <42211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42211#issuecomment-398340774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42211&attempt_id=e14bc6f9-b797-4b42-9079-b3d059b6288b)

Attempted: tests.boot.biosUsb

Partial log (click to expand)
```
machine# [  575.313458] [2031]: Failed to unmount /nix/.ro-store: Device or resource busy
machine# [  575.314430] [2032]: Unmounting '/iso'.
machine# [  575.314793] [2032]: Failed to unmount /iso: Device or resource busy
machine# [  575.316568] ACPI: Preparing to enter system sleep state S5
machine# [  575.317072] reboot: Power down
collecting coverage data
syncing
test script finished in 605.13s
cleaning up
/nix/store/p7ljxs6yc50y2cn81m36h3z963g6hdd1-vm-test-run-boot-bios-usb
```
