From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Replace several activation script snippets with declarative configuration
Date: Sun, 30 Sep 2018 20:08:01 +0000
Message-ID: <47563.c425747953@nixpkgs.nixlore.dev>
In-Reply-To: <47563@nixpkgs.nixlore.dev>
References: <47563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47563#issuecomment-425747953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47563&attempt_id=1f78ce86-4bc7-4158-893e-00b3bb9063fe)

Attempted: tests.boot.biosCdrom, tests.boot.netboot, tests.boot.uefiUsb

Partial log (click to expand)
```
machine# [  646.539777] [2829]: Failed to unmount /iso: Device or resource busy
machine# [  646.547642] ACPI: Preparing to enter system sleep state S5
machine# [  646.550209] reboot: Power down
collecting coverage data
syncing
test script finished in 677.64s
cleaning up
/nix/store/6ns4pb600xm5k0a0bvqwsh7lj15v56y1-vm-test-run-boot-bios-cdrom
/nix/store/1wkwi0rq21rg3fakn1x627zpkdp89sfq-vm-test-run-boot-netboot
/nix/store/a2scfnjwipf4zyb0046ixaglsbmdimg2-vm-test-run-boot-uefi-usb
```
