From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] electron_45-bin: 45.4.1 -> 45.8.2
Date: Sat, 19 Dec 2026 17:27:00 +0000
Message-ID: <604736.patch.71e5629eec1d@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/71e5629eec1decfec67142b4876a117195f84199
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219172700.IEm_KlxAOKl-2WCNMv9Sple3phydFINj_bQXGIQcJvE@z>

- Changelog: https://github.com/electron/electron/releases/tag/v45.8.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.4.1...v45.8.2
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 4cc214b54bc1..1d139fa049ae 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -30,11 +30,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "d080c3b05a01bd16137f2c12ab9ebf083c577757fe846844ba325bafa8e8bdf4",
-            "aarch64-linux": "3da04c450fa682e3b80961e92a918a1c2a1a10796527a7e63dec7b8e466b6334",
-            "headers": "00xi69gfpgiwg9x10gnbv07fzbvzw6vjmyi124w092cng8pwgr8n",
-            "x86_64-linux": "e1d077c7a087d7e344350ea0c5cd2b7dc5af3d9bf7979474f38e0fc1a560b875"
+            "aarch64-darwin": "4b70082b29acbb746d1a0d4f20290ca7f988f2c07a29a2082b2b3b88bac79b1e",
+            "aarch64-linux": "95495383472fad0dd0ad369db46ec53b59ec74b47ce44efc3f67011b8b31eecc",
+            "headers": "1yvwnbizi1qp7chmqcy9kgbz8b31mxm64wikdq0lwjf01s2d0smq",
+            "x86_64-linux": "fac4e412c83c71d4fe78c098aba46486db84e76e7511bce28dfe914ee2c737a3"
         },
-        "version": "45.4.1"
+        "version": "45.8.2"
     }
 }
