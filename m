From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] if users.mutableUsers is false, require root password to be set
Date: Sun, 14 Dec 2014 12:51:33 +0000
Message-ID: <5329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5329
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixos-install` with `users.mutableUsers = false;` currently doesn't work. Following PR requires root password to be set once immutable users are used.

Also fixes #3788

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5329
base-commit: fa4e45f20cc7049ed99fd81d96fc1f67b2a870f6
