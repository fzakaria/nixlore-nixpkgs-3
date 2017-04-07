From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-generic-builder: Expose haskell and system build inputs.
Date: Fri, 07 Apr 2017 14:17:30 +0000
Message-ID: <24710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24710
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to build envs for building haskell packages that are
more complicated than the default env currently exported, e.g. a
single composite env that can be used to build multiple packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24710
base-commit: a5ee494046b4259a4a2dfea95776faa898d1bd26
