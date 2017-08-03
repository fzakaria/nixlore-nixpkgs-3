From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome-shell ignores user settings.
Date: Thu, 03 Aug 2017 12:39:09 +0000
Message-ID: <27901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27901
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Issue description
In Nix unstable, it seems that Gnome shell doesn't care about user settings.
Favorites, for example, are reset on each reboot.
Cannot change background (setting is saved but nothing happens).
Gnome tweak tools cannot affect gnome shell settings.
Everything works fine in _NixOs 17.03_. 
Actually, reverting restores user settings as before.

### Steps to reproduce
Install Gnome.
Update to _NixOs 17.09_.
Try to change background. ---> Does nothing.
Change favorites.
Reboot. ---> Favorites changes are discarded.

## Technical details

* System: 17.09pre111447.a7c8f5e419 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13

Have a nice day,

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27901
