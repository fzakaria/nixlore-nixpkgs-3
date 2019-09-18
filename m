From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: revert "compile with DWARF support by default"
Date: Wed, 18 Sep 2019 15:53:22 +0000
Message-ID: <69032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69032
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commits 2021578686790d2c733eb1fa9c2034826996b176 and
f4316473d94e0e5eff2736bd24dc802e09752771 from PR #68362.

Fixes https://github.com/NixOS/nixpkgs/issues/69023.

I'm running tests builds right now to verify that this change actually fixes the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69032
base-commit: 760b677c19ba6b1e6988e72c912270a561516939
