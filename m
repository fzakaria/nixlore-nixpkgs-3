From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] giflib: fix build on darwin by patch submitted upstream
Date: Fri, 27 Sep 2019 17:48:34 +0000
Message-ID: <69677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69677
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It broke by the update in 3605f128.  The patch seems OK on a quick look.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69677
base-commit: c455adcc42f9b2b62376b9fee99a0c5004a52425
