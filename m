From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] calc: remove redundant groff dependency
Date: Sun, 18 Sep 2016 22:51:16 +0000
Message-ID: <18748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18748
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. wasn't even using groff. just referenced it in the makefiles without calling it properly or really needing it.
2. one of multiple groff -> mandoc test subjects

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18748
base-commit: 4ec5e729c470bdad498777cd399e84cd461902eb
