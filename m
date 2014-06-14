From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix idris & llvm-general builds
Date: Sat, 14 Jun 2014 23:25:26 +0000
Message-ID: <2941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2941
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm-general currently does not build its haddock docs, temporary workaround to disable haddock for it.

idris needs an older parsers, select it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2941
base-commit: 06af50ff42fa34b99cc42c3ef9d44cbf1269d935
