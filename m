From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ldb: strip non-standard binaries
Date: Tue, 19 Apr 2016 12:01:57 +0000
Message-ID: <14821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14821
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LDB has binaries in /modules, and this pull gcc and other build time dependencies in runtime packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14821
base-commit: b42bff4630b9a67a5a8edb14bcdcae2790f502f2
