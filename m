From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-compute-image: provide correct MTU
Date: Sun, 08 Apr 2018 06:50:15 +0000
Message-ID: <38605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38605
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully fixes #38543 but I don't know if eth0 is the correct name; there might also be extra interfaces that would also need this setting?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38605
base-commit: d1d52adb5baebe56c49bf388ae62210573efc09d
