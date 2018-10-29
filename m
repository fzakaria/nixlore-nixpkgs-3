From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: escape spaces in fstab with \040
Date: Mon, 29 Oct 2018 01:47:06 +0000
Message-ID: <49354.c433764571@nixpkgs.nixlore.dev>
In-Reply-To: <49354@nixpkgs.nixlore.dev>
References: <49354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49354#issuecomment-433764571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49354&attempt_id=3f04ecaa-387d-412c-b3ff-fb9a50907953)

Attempted: tests.installer.zfsroot

Partial log (click to expand)
```
machine# [   32.832877] systemd-shutdown[1]: All loop devices detached.
machine# [   32.833694] systemd-shutdown[1]: Detaching DM devices.
machine# [   32.835719] ACPI: Preparing to enter system sleep state S5
machine# [   32.836566] reboot: Power down
collecting coverage data
syncing
test script finished in 559.81s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/dk7da9yrmi1afg74ka3a6vkbgkzh4sn6-vm-test-run-installer-zfs-root
```
