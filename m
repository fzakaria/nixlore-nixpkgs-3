From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] virt-manager: Fix 'ImportError: No module named libvirt' and add Spice support
Date: Wed, 08 Jan 2014 23:50:39 +0000
Message-ID: <1475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1475
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error was due to libvirt 1.2.0 no longer including the python bindings; it is
a separate package now.

Also added a missing Spice widget for virt-manager, it allows graphical interaction with VMs much faster than VNC.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1475
base-commit: 501008ad6f742c40888ef2b9ddf983373cd8d38a
