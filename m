From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove caches from liferea, evince and network-manager-applet
Date: Sun, 01 Dec 2013 19:31:10 +0000
Message-ID: <1313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1313
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes caches generated at build time (which collide with each other and are incomplete).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1313
base-commit: 12404fd7a03e1ef3b9a578785eaa4c6d77ce363c
