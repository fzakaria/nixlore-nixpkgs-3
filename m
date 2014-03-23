From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virt-manager: update to 1.0.1, fix&update dependencies, gtk3 support
Date: Sun, 23 Mar 2014 17:25:51 +0000
Message-ID: <2015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2015
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This work is based on @bjornfor branch:
https://github.com/bjornfor/nixpkgs/tree/virt-manager-version-bump
- Vte, add gtk3 support, enable introspection, update to 0.35.90
- Spice-gtk, add gtk3 support
- gtk-vnc, add gtk3 support
- Add libvirt-glib (thanks @bjornfor)

TODO (not major): fix virt-manager complaining about avahi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2015
base-commit: 85b1ede2bfa8c8e7cf946a7372d3b05f15e7735a
