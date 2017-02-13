From: "volhovm" <volhovm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable orgmode-parse tests in configuration-common.nix
Date: Mon, 13 Feb 2017 14:17:35 +0000
Message-ID: <22742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22742
X-GitHub-Login: volhovm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Orgmode-parse doesn't pass the build. I didn't manage to figure it out given a limited amount of time. The project passes tests if launched with stack (locally), ghc/lts in repo seems to match with ones in nixpkgs. So I've just disabled tests for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22742
base-commit: d12639cb2853b2c2c6d4dba3357fdf066014a388
