From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] New packages: libgksu, gksu
Date: Tue, 05 Aug 2014 21:46:47 +0000
Message-ID: <3473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3473
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, add `libgksu` and `gksu` to `nixpkgs`.

These derivations are based on gentoo and archlinux packages for `libgksu` and `gksu`.

GKSu is a library that provides a Gtk+ frontend to `su` and `sudo`. It supports login shells and preserving environment when acting as a `su` frontend. It is useful to menu items or other graphical programs that need to ask a user's password to run another program as another user.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3473
base-commit: d5b5d763cd5a123c02d43d1e3eaff3141609c9ea
