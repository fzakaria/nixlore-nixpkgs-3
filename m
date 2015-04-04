From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pandoc: fix on GHC 7.10
Date: Sat, 04 Apr 2015 20:14:05 +0000
Message-ID: <7168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7168
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes Pandoc on GHC 7.10. These patches should no longer be necessary when these versions are released:
- pandoc-citeproc > 0.6
- pandoc > 1.13.2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7168
base-commit: 5fa1644d28c22073b4c2ba71bc03f2666ebfb5f3
