From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm can't start a GNOME wayland session
Date: Mon, 25 Feb 2019 12:50:07 +0000
Message-ID: <56342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56342
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Mostly opening for investigation, someone in IRC mentioned that they couldn't
get a wayland session to start when using lightdm, as they noticed this when `$XDG_SESSION_TYPE == x11`.

I was then able to reproduce this within a VM.

### Steps to reproduce
1. Enable GNOME3 and use lightdm as a display-manager
2. Try to start the `GNOME` session
3. Realize that you're running the `gnome-xorg` session

---
cc @hedning @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56342
