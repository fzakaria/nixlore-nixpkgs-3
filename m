From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs, spl: 0.7.5 -> 0.7.6
Date: Wed, 07 Feb 2018 23:00:24 +0000
Message-ID: <34713.c363940728@nixpkgs.nixlore.dev>
In-Reply-To: <34713@nixpkgs.nixlore.dev>
References: <34713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34713#issuecomment-363940728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34713&attempt_id=9f8c1d90-136a-4f69-8706-db8460c0edeb)

Partial log (click to expand)
```
machine# [   45.472521] systemd-shutdown[1]: Deactivating swaps.
machine# [   45.473653] systemd-shutdown[1]: All swaps deactivated.
machine# [   45.476629] ACPI: Preparing to enter system sleep state S5
machine# [   45.477794] reboot: Power down
collecting coverage data
syncing
test script finished in 2235.21s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/mjz807z8ibvq3qxry022anhf2qp0is3j-vm-test-run-installer-zfs-root
```
