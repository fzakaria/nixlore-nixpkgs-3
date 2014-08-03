From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot run a headless X: Xvfb cannot find xkbcomp
Date: Sun, 03 Aug 2014 11:51:27 +0000
Message-ID: <3441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3441
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to find a way to run Xvfb. Any ideas?

```
$ Xvfb :10 -ac -xkbdir /nix/store/2v0cxzxvsn7nw2gx380rdhnjizrb01sk-xkeyboard-config-2.11/etc/X11/xkb -nolisten tcp -screen 0 1680x1050x16
Initializing built-in extension Generic Event Extension
Initializing built-in extension SHAPE
Initializing built-in extension MIT-SHM
Initializing built-in extension XInputExtension
Initializing built-in extension XTEST
Initializing built-in extension BIG-REQUESTS
Initializing built-in extension SYNC
Initializing built-in extension XKEYBOARD
Initializing built-in extension XC-MISC
Initializing built-in extension SECURITY
Initializing built-in extension XINERAMA
Initializing built-in extension XFIXES
Initializing built-in extension RENDER
Initializing built-in extension RANDR
Initializing built-in extension COMPOSITE
Initializing built-in extension DAMAGE
Initializing built-in extension MIT-SCREEN-SAVER
Initializing built-in extension DOUBLE-BUFFER
Initializing built-in extension RECORD
Initializing built-in extension DPMS
Initializing built-in extension X-Resource
Initializing built-in extension XVideo
Initializing built-in extension XVideo-MotionCompensation
Initializing built-in extension GLX
sh: /nix/store/6ig9jdqpa3zg6l4c9yp54lmc67v44psb-xorg-server-1.14.6/bin/xkbcomp: No such file or directory
sh: /nix/store/6ig9jdqpa3zg6l4c9yp54lmc67v44psb-xorg-server-1.14.6/bin/xkbcomp: No such file or directory
XKB: Failed to compile keymap
Keyboard initialization failed. This could be a missing or incorrect setup of xkeyboard-config.
(EE)
Fatal server error:
(EE) Failed to activate core devices.(EE)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3441
