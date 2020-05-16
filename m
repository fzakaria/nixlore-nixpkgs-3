From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VNC-Server module
Date: Sat, 16 May 2020 21:58:09 +0000
Message-ID: <87987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87987
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I would like to connect to a headless NixOS system via VNC.

I looked many times for ["vnc" in NixOS options](https://nixos.org/nixos/options.html#vnc), but found nothing.

Now i found out, that there is a [x11vnc package](https://nixos.org/nixos/packages.html?channel=nixos-20.03&query=x11vnc), but again no option.

So i searched nixpkgs for "x11vnc" and found: [terminal-server.nix](https://github.com/NixOS/nixpkgs/blob/nixos-20.03/nixos/modules/services/x11/terminal-server.nix)

It looks like what i want, but has no option to enable and is not documented anywhere.

Please provide a proper vnc-server option!

cc who edited  terminal-server: @domenkozar @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87987
