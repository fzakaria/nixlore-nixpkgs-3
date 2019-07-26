From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "qtbase: Fix paths returned by qmake -query"
Date: Fri, 26 Jul 2019 23:56:12 +0000
Message-ID: <65446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65446
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#57097 to fix the `qt-full` build.

`qmake` is not expected to work correctly outside of the Nix builder or a `qt5.env`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65446
base-commit: 0f6bda38fe1148d191cf619e69cb47f17cc184cf
