From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nm-applet: Segmentation fault
Date: Wed, 27 Jul 2016 20:55:57 +0000
Message-ID: <17319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17319
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have use i3wm and sometimes run nm-applet for managing network connections.
Today I got:

```
** (nm-applet:4844): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Segmentation fault
```

When I tried run nm-applet under root then got "Segmentation fault" without the warning.

Some times ago I had run nm-applet without any troubles.
### Steps to reproduce

Run `nm-applet`.
## Technical details
- System: 16.03.1148.c78f7c4 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.1148.c78f7c4"
- Linux nixos 4.6.4 #1-NixOS SMP Mon Jul 11 16:30:07 UTC 2016 x86_64 GNU/Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17319
