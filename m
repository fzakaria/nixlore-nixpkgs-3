From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document GTK3 app dependencies
Date: Thu, 02 Oct 2014 15:30:33 +0000
Message-ID: <4369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4369
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK3 apps require at least gnome3.gnome_icon_theme to be installed into either the system, default, or user profile. This should, at the least, be documented somewhere, and potentially should be installed by default in NixOS with X11 enabled, or a wrapper should be created so that all GTK3 apps in nixpkgs are launched with GTK environment variables pointing into this package.

Where the theme is searched for depends on $XDG_DATA_DIRS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4369
