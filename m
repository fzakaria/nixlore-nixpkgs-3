From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos/gdk-pixbuf.nix:_don=E2=80=99t_set_GDK=5FPIXBU?= =?utf-8?q?F=5FMODULE=5FFILE_in_cross?=
Date: Thu, 07 May 2020 19:42:58 +0000
Message-ID: <87212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87212
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From 6c5983a291530f040deb97881e80cca373a5b29e, this should not be
necessary for gdk-pixbuf to work correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87212
base-commit: d3760d44ee12321d5ee249619695a0f469aaffab
