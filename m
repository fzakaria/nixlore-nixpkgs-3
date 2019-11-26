From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evaluate the necessity of gdk-pixbuf-xlib
Date: Tue, 26 Nov 2019 15:40:14 +0000
Message-ID: <74272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74272
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://mail.gnome.org/archives/desktop-devel-list/2019-November/msg00009.html, gdk-pixbuf-xlib is being deprecated and will be moved into a separate package in the next GNOME release (March 2020). Before then, we should find out what packages depend on it. I suggest disabling the xlib support by default and see what breaks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74272
