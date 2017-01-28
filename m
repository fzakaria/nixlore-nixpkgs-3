From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] termite: unbreak by packaging vte-ng
Date: Sat, 28 Jan 2017 00:05:31 +0000
Message-ID: <22220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22220
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

termite broke when upgrading Gnome, as this removed a
dependency from the tree. I packaged this dependency (vte-ng) based upon
the work of @globin in https://github.com/NixOS/nixpkgs/issues/22026.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22220
base-commit: 5213e6326cef7011ba777439737842365534fa81
