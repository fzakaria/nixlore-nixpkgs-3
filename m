From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv-3.x: fix build on OS X
Date: Sat, 17 Jun 2017 18:14:37 +0000
Message-ID: <26673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26673
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build of the opencv-contrib modules on OS X. I tested that the build on Linux keeps working.

The idea of this fix was contributed by @jcberentsen in https://github.com/LumiGuide/haskell-opencv/pull/87.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26673
base-commit: fd92d817a33c24041feba3df3c11dbc987b4f331
