From: "vlstill" <vlstill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] LLVM plugin for ld.gold support
Date: Sat, 17 Aug 2013 17:36:02 +0000
Message-ID: <840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/840
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable plug-in support in binutils_gold and enable building of gold plug-in in LLVM. This allows ld.gold to link LLVM IL. (Not my patches but still I believe this is important feature)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/840
base-commit: d6b4ed9e3cfc2d8988f1aedfb5abd9d5291b02fc
