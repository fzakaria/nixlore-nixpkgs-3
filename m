From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run second Xorg session: Error compiling keymap (server-1)
Date: Fri, 24 Jun 2016 11:23:31 +0000
Message-ID: <16472.c228321405@nixpkgs.nixlore.dev>
In-Reply-To: <16472@nixpkgs.nixlore.dev>
References: <16472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16472#issuecomment-228321405
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh..you are right..
I tried run with XKB_BINDIR and it's open black screen and freeze PC.

```
[  1996.731] (II) config/udev: Adding input device Dell WMI hotkeys (/dev/input/event7)
[  1996.731] (**) Dell WMI hotkeys: Applying InputClass "evdev keyboard catchall"
[  1996.731] (**) Dell WMI hotkeys: Applying InputClass "Keyboard catchall"
[  1996.732] (II) systemd-logind: got fd for /dev/input/event7 13:71 fd 15 paused 1
[  1996.732] (II) systemd-logind: releasing fd for 13:71
[  1996.742] (EE) intel(0): failed to set mode: Permission denied [13]
[  1996.742] (II) intel(0): EDID vendor "SEC", prod id 21569
[  1996.742] (II) intel(0): Printing DDC gathered Modelines:
[  1996.742] (II) intel(0): Modeline "1366x768"x0.0   71.56  1366 1414 1446 1510  768 770 775 789 +hsync -vsync (47.4 kHz eP)
[  2033.197] (II) systemd-logind: got pause for 226:0
[  2033.925] (EE) systemd-logind: ReleaseControl failed: Connection was disconnected before a reply was received
[  2033.925] (II) Server terminated successfully (0). Closing log file.
```
