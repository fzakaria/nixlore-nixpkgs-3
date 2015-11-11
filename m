From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: numba: fix build on darwin
Date: Wed, 11 Nov 2015 18:40:19 +0000
Message-ID: <10974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10974
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's probably a better fix, but could not figure out it yet. (E.g. maybe darwin build should use clang++ instead of clang, but could not find how that's configured.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10974
base-commit: 20336987f91fcc5e04a75a3ecddfa865f06cd5aa
