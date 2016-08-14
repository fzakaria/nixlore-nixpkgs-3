From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE auto mounting stopped working
Date: Sun, 14 Aug 2016 23:39:02 +0000
Message-ID: <1398.c239705559@nixpkgs.nixlore.dev>
In-Reply-To: <1398@nixpkgs.nixlore.dev>
References: <1398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1398#issuecomment-239705559
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if I am experiencing the same problem.
I'm using nixos unstable with i3 and pcmanfm and trying udisk2 service for auto mounting usb but the daemon doesn't start automatically for me and manually (without the no debug flag) detects the usb and udisk2 adds a uevents for sdb and sdb1 but doesn't show more information neither load it.

> 01:19:45.388:[12002]:[DEBUG]: uevent add /sys/devices/pci0000:00/0000:00:1d.0/usb1/1-1/1-1.3/1-1.3:1.0/host4/target4:0:0/4:0:0:0/block/sdb [udiskslinuxprovider.c:902, udisks_linux_provider_handle_uevent()]
> 01:19:45.436:[12002]:[DEBUG]: uevent add /sys/devices/pci0000:00/0000:00:1d.0/usb1/1-1/1-1.3/1-1.3:1.0/host4/target4:0:0/4:0:0:0/block/sdb/sdb1 [udiskslinuxprovider.c:902, udisks_linux_provider_]

I would be very grateful for any solution.
