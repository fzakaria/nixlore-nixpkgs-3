From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libxkbcommon: Remove `--version-script` from Makefile on Darwin.
Date: Sun, 27 Sep 2015 15:43:04 +0000
Message-ID: <10094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10094
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--version-script` as an argument to `ld` is not supported on OS X.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10094
base-commit: 6070cd09fc8382528788e86d44537a7d9ccdd9f1
