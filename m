From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: Set default system include flags for non-gcc c++ on Linux
Date: Fri, 06 Mar 2015 19:05:37 +0000
Message-ID: <6688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6688
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, clang can't find libstdc++. This needs to happen in the wrapper
so that the libc++ setup hook can still override it

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6688
base-commit: 6b53021205cba1074ecddcdd269feb7bad9b34a9
