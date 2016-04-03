From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnome3.20: init at 3.20.0
Date: Sun, 03 Apr 2016 09:46:35 +0000
Message-ID: <14366.c204926199@nixpkgs.nixlore.dev>
In-Reply-To: <14366@nixpkgs.nixlore.dev>
References: <14366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14366#issuecomment-204926199
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build nixos/tests/gnome3-gdm.nix
machine# [   41.188876] dhclient[668]: DHCPDISCOVER on eth1 to 255.255.255.255 port 67 interval 13
machine: exit status 0
machine: making screenshot ‘screen.png’
machine: sending monitor command: screendump /nix/store/gic3cph6zzczj9n56cn0m0wrwwn1s1q3-vm-test-run-gnome3-gdm/screen.png.ppm
collecting coverage data
machine: running command: test -e /sys/kernel/debug/gcov
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
cleaning up
killing machine (pid 66)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-gnome3-gdm.drv-0/vde1.ctl': Directory not empty
/nix/store/gic3cph6zzczj9n56cn0m0wrwwn1s1q3-vm-test-run-gnome3-gdm

$ echo $?
1
```
