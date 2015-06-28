From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix detection of clang toolset
Date: Sun, 28 Jun 2015 19:37:30 +0000
Message-ID: <8547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8547
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes boost buildable under clangStdenv and libcxxStdenv on non-darwin.

Tested and working locally.

cc @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8547
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
