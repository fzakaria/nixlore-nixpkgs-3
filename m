From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: print commit date
Date: Sun, 22 Feb 2015 19:15:18 +0000
Message-ID: <6522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6522
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit date can be used as a version number in packages that don't
have proper releases.

---

nix-prefetch-git prints some messages to stdout and some to stderr. I don't see the pattern (not only error messages are printed to stderr), so I've added this new printout to stdout.

Should fix half of https://github.com/NixOS/nixpkgs/issues/6479.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6522
base-commit: f898ca1a2eda2d768321256cb90d5dd54ae15565
