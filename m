From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bind: Fix patching Makefile.in
Date: Thu, 24 Dec 2015 10:59:28 +0000
Message-ID: <11925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11925
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no postPatchPhase.

Fixes a bug introduced by the libressl patch, should have either been postPatch or like this which probably is cleaner anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11925
base-commit: 12a0e0956379dec39952edf6327f7a144b527980
