From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK theme not used when application is run from GNOME shell activites
Date: Sat, 24 Oct 2015 16:12:54 +0000
Message-ID: <10577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10577
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

System info:
Gnome3
nixos-version: 16.03.git.e57024fM (Emu)

Steps to reproduce:
1. Install a GTK theme not included with gnome by default. For example "theme-vertex"
2. Choose the theme in gnome-tweak-tool.
2a. I had to reboot for the theme change to be visible. I also think this is a bug.
3. Open gedit from activities->all applications. Observe that vertex theme is **not** used.
4. Open gedit from terminal. Observe that vertex theme is used

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10577
