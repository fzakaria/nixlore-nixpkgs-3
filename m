From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename gtk+ to gtk
Date: Tue, 19 Mar 2019 03:57:58 +0000
Message-ID: <57887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57887
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
> tl;dr: GTK is GTK, not GTK+. The documentation has been updated, and the pkg-config file for the future 4.0 major release is now called "gtk4"`

https://mail.gnome.org/archives/gtk-devel-list/2019-February/msg00000.html

Opening an issue because it's a little chore.

#### Things to do
- [x]  Move `gtk+` in nixpkgs to `gtk`
- [ ] Change derivation name
- [x] Remove all references to `gtk+` in documentation, package descriptions, and comments.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57887
