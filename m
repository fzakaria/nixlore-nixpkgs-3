From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs: '$out/lib/udev/vdev_id -d sdc': No such file or directory
Date: Wed, 02 Jul 2014 07:15:23 +0000
Message-ID: <3161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3161
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I plugged in my backup disk and got the following error message:

`systemd-udevd[5256]: failed to execute '/nix/store/8cy1h04vqmh6nv34ki6z9sy2xvk5ky5d-systemd-212/lib/udev/$out/lib/udev/vdev_id' '$out/lib/udev/vdev_id -d sdc': No such file or directory`

@wizeman, you are the maintainer of the `zfs` package, right? The path seems to be set in line 25. Why is it failing? I am running a NixOS build from the git repo with kernel `3.15.3`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3161
