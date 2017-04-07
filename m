From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple DEs with GDM
Date: Fri, 07 Apr 2017 18:25:40 +0000
Message-ID: <24719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24719
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Multiple Desktop Environments do not appear to work with GDM on 17.03

### Steps to reproduce

Enable GDM and disable other display managers in configuration.nix.
Enable both GNOME and Plasma.
Rebuild and reboot. Only GNOME loads and you have no option for Plasma.
There should be a cog near the login area on GDM. Nothing there.
nix-env -i xfdesktop (xfce4 desktop) and plasma-desktop.
Both build and install well.
Reboot. 
Again. No selection method on GDM. Login goes straight to GNOME, as expected.

## Technical details

I don't think any are needed. But I can provide whatever is requested.

* System: NixOS: 17.03.889.9626bc7db7 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.889.9626bc7db7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24719
