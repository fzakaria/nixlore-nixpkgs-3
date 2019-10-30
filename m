From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift service not working
Date: Wed, 30 Oct 2019 18:24:59 +0000
Message-ID: <72270.c548050036@nixpkgs.nixlore.dev>
In-Reply-To: <72270@nixpkgs.nixlore.dev>
References: <72270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72270#issuecomment-548050036
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There you go
```
-- Logs begin at Fri 2019-09-27 13:13:03 CEST, end at Wed 2019-10-30 19:19:38 CET. --
Oct 09 08:47:38 nixos systemd[1538]: Started Redshift colour temperature adjuster.
Oct 09 08:47:38 nixos redshift[1611]: Using method `randr'.
Oct 09 08:47:38 nixos redshift[1611]: Waiting for initial location to become available...
Oct 09 08:47:38 nixos redshift[1611]: Location: 49.00 N, 9.00 E
Oct 09 09:16:23 nixos systemd[1538]: Stopped Redshift colour temperature adjuster.
-- Reboot --
Oct 09 09:17:23 nixos systemd[1530]: Started Redshift colour temperature adjuster.
Oct 09 09:17:23 nixos redshift[1601]: Using method `randr'.
Oct 09 09:17:23 nixos redshift[1601]: Waiting for initial location to become available...
Oct 09 09:17:23 nixos redshift[1601]: Location: 49.00 N, 9.00 E
Oct 11 21:25:06 nixos systemd[1530]: Stopping Redshift colour temperature adjuster...
Oct 11 21:25:11 nixos systemd[1530]: Stopped Redshift colour temperature adjuster.
Oct 11 22:34:51 nixos systemd[1530]: Started Redshift colour temperature adjuster.
Oct 11 22:34:51 nixos redshift[28439]: Using method `randr'.
Oct 11 22:34:51 nixos redshift[28439]: Waiting for initial location to become available...
Oct 11 22:34:51 nixos redshift[28439]: Location: 49.00 N, 9.00 E
Oct 13 22:15:01 nixos systemd[1530]: redshift.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Oct 13 22:32:51 nixos systemd[1530]: Stopping Redshift colour temperature adjuster...
Oct 13 22:32:55 nixos systemd[1530]: Stopped Redshift colour temperature adjuster.
-- Reboot --
Oct 13 22:35:35 nixos systemd[1575]: Started Redshift colour temperature adjuster.
Oct 13 22:35:35 nixos redshift[1648]: Using method `randr'.
Oct 13 22:35:35 nixos redshift[1648]: Waiting for initial location to become available...
Oct 13 22:35:35 nixos redshift[1648]: Location: 49.00 N, 9.00 E
Oct 13 22:38:34 nixos systemd[1575]: redshift.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Oct 13 22:41:59 nixos systemd[1575]: Stopping Redshift colour temperature adjuster...
Oct 13 22:42:03 nixos systemd[1575]: Stopped Redshift colour temperature adjuster.
-- Reboot --
Oct 13 22:43:03 nixos systemd[1548]: Started Redshift colour temperature adjuster.
Oct 13 22:43:03 nixos redshift[1622]: Using method `randr'.
Oct 13 22:43:03 nixos redshift[1622]: Waiting for initial location to become available...
Oct 13 22:43:03 nixos redshift[1622]: Location: 49.00 N, 9.00 E
Oct 14 08:12:52 nixos systemd[1548]: Stopping Redshift colour temperature adjuster...
Oct 14 08:12:56 nixos systemd[1548]: Stopped Redshift colour temperature adjuster.
-- Reboot --
Oct 14 08:13:51 nixos systemd[1549]: Started Redshift colour temperature adjuster.
Oct 14 08:13:51 nixos redshift[1622]: Using method `randr'.
Oct 14 08:13:51 nixos redshift[1622]: Waiting for initial location to become available...
Oct 14 08:13:51 nixos redshift[1622]: Location: 49.00 N, 9.00 E
Oct 14 19:06:07 nixos systemd[1549]: Stopping Redshift colour temperature adjuster...
Oct 14 19:06:12 nixos systemd[1549]: Stopped Redshift colour temperature adjuster.
Oct 14 20:49:18 nixos systemd[1549]: Started Redshift colour temperature adjuster.
Oct 14 20:49:18 nixos redshift[19465]: Using method `randr'.
Oct 14 20:49:18 nixos redshift[19465]: Waiting for initial location to become available...
Oct 14 20:49:18 nixos redshift[19465]: Location: 49.00 N, 9.00 E
-- Reboot --
Oct 21 17:58:31 nixos systemd[1478]: Started Redshift colour temperature adjuster.
Oct 21 17:58:31 nixos redshift[1612]: Using method `randr'.
Oct 21 17:58:31 nixos redshift[1612]: Waiting for initial location to become available...
Oct 21 17:58:31 nixos redshift[1612]: Location: 49.00 N, 9.00 E
Oct 26 12:40:11 nixos systemd[1478]: Stopping Redshift colour temperature adjuster...
Oct 26 12:40:15 nixos systemd[1478]: Stopped Redshift colour temperature adjuster.
-- Reboot --
Oct 26 12:42:31 nixos systemd[1574]: Started Redshift colour temperature adjuster.
Oct 26 12:42:31 nixos redshift[1649]: Using method `randr'.
Oct 26 12:42:31 nixos redshift[1649]: Waiting for initial location to become available...
Oct 26 12:42:31 nixos redshift[1649]: Location: 49.00 N, 9.00 E
Oct 28 11:17:58 nixos systemd[1574]: Stopping Redshift colour temperature adjuster...
Oct 28 11:18:02 nixos systemd[1574]: Started Redshift colour temperature adjuster.
Oct 28 11:18:02 nixos redshift[1562]: Using method `randr'.
Oct 28 11:18:02 nixos redshift[1562]: Waiting for initial location to become available...
Oct 28 11:18:02 nixos redshift[1562]: Location: 49.00 N, 9.00 E
Oct 28 11:56:15 nixos systemd[1574]: redshift.service: Failed to open /nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/redshift.service: No such file or directory
Oct 28 11:56:15 nixos systemd[1574]: redshift.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Oct 28 19:11:48 nixos systemd[1574]: redshift.service: Failed to open /nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/redshift.service: No such file or directory
Oct 29 21:03:09 nixos systemd[1574]: redshift.service: Failed to open /nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/redshift.service: No such file or directory
Oct 29 21:03:09 nixos systemd[1574]: redshift.service: Failed to open /nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/redshift.service: No such file or directory
Oct 29 21:03:09 nixos systemd[1574]: redshift.service: Failed to open /nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/redshift.service: No such file or directory
Oct 29 21:03:20 nixos systemd[1574]: redshift.service: Failed to open /nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/redshift.service: No such file or directory
-- Reboot --
Oct 29 21:06:44 nixos systemd[1554]: redshift.service: Failed to open /nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/redshift.service: No such file or directory
Oct 29 21:10:47 nixos systemd[1554]: redshift.service: Failed to open /nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/redshift.service: No such file or directory
Oct 29 21:24:07 nixos systemd[1554]: redshift.service: Failed to open /nix/store/g5gp928z33yl0mxhg5prgq0cp5ky2vgw-unit-redshift.service/redshift.service: No such file or directory
```
