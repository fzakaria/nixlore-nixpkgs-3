From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard backlight doesn't work
Date: Sun, 14 Apr 2019 13:59:28 +0000
Message-ID: <59421.c482982141@nixpkgs.nixlore.dev>
In-Reply-To: <59421@nixpkgs.nixlore.dev>
References: <59421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59421#issuecomment-482982141
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have this :

```bash
ls -al /sys/class/leds/
total 0
drwxr-xr-x  2 root root 0 14 avril 15:57 .
drwxr-xr-x 56 root root 0 14 avril 15:51 ..
lrwxrwxrwx  1 root root 0 14 avril 15:57 input0::capslock -> ../../devices/platform/i8042/serio0/input/input0/input0::capslock
lrwxrwxrwx  1 root root 0 14 avril 15:57 input0::numlock -> ../../devices/platform/i8042/serio0/input/input0/input0::numlock
lrwxrwxrwx  1 root root 0 14 avril 15:57 input0::scrolllock -> ../../devices/platform/i8042/serio0/input/input0/input0::scrolllock
lrwxrwxrwx  1 root root 0 14 avril 15:57 input35::capslock -> ../../devices/pci0000:00/0000:00:1c.0/0000:02:00.0/usb3/3-1/3-1:1.2/0003:046D:C52B.0003/0003:046D:4016.0005/input/input35/input35::capslock
lrwxrwxrwx  1 root root 0 14 avril 15:57 input35::compose -> ../../devices/pci0000:00/0000:00:1c.0/0000:02:00.0/usb3/3-1/3-1:1.2/0003:046D:C52B.0003/0003:046D:4016.0005/input/input35/input35::compose
lrwxrwxrwx  1 root root 0 14 avril 15:57 input35::kana -> ../../devices/pci0000:00/0000:00:1c.0/0000:02:00.0/usb3/3-1/3-1:1.2/0003:046D:C52B.0003/0003:046D:4016.0005/input/input35/input35::kana
lrwxrwxrwx  1 root root 0 14 avril 15:57 input35::numlock -> ../../devices/pci0000:00/0000:00:1c.0/0000:02:00.0/usb3/3-1/3-1:1.2/0003:046D:C52B.0003/0003:046D:4016.0005/input/input35/input35::numlock
lrwxrwxrwx  1 root root 0 14 avril 15:57 input35::scrolllock -> ../../devices/pci0000:00/0000:00:1c.0/0000:02:00.0/usb3/3-1/3-1:1.2/0003:046D:C52B.0003/0003:046D:4016.0005/input/input35/input35::scrolllock
lrwxrwxrwx  1 root root 0 14 avril 15:57 phy0-led -> ../../devices/pci0000:00/0000:00:1c.6/0000:04:00.0/leds/phy0-led
```
