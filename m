From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sun, 03 Nov 2013 06:32:20 +0000
Message-ID: <1119.c27639770@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27639770
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, the more the merrier!

I stopped because I didn't know how to continue. At that point I sent a mail to the ML hoping for some help.

Pasting the error here for reference (maybe someone reading this knows how to fix it?):
```
$ ./result/bin/virt-manager
  ERROR:root:Could not find any typelib for LibvirtGLib
  Traceback (most recent call last):
    File "/nix/store/p5mp949clwqj05kdrk4r4hrw156649mr-virt-manager-0.10.0/share/virt-manager/.virt-manager-wrapped", line 33, in <module>
      from gi.repository import LibvirtGLib
  ImportError: cannot import name LibvirtGLib
```
