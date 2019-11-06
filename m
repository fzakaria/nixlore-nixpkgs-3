From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg: add options for QuickSync and libaom AV1
Date: Wed, 06 Nov 2019 21:30:03 +0000
Message-ID: <72941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72941
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow users to optionally compile with support for Intel's QuickSync
hardware accelerated encoding, and libaom AV1 encoding. Set to false by
default.

Also wondering if anybody would like to set any of these to true by default so users don't have to spend hours compiling for these features. If so I will make a separate pr to staging for that, since it will cause a massive rebuild.


cc @codyopel  @Fuuzetsu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72941
base-commit: c7fbf93ecc8d009c0b1598fb443fb3088b6489a8
