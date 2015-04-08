From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Qt: build with -pipe for some amount of parallelism
Date: Wed, 08 Apr 2015 19:45:58 +0000
Message-ID: <7277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7277
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building Qt is the most annoying part of rebuilding a system because it has a fuckton of dependencies, a lot of things depend on it, and it builds on a single core only.

-pipe should improve that a tiny bit, I think. (I didn't have the patience to measure build times yet.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7277
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
