From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] electron-chromedriver_45: 45.4.1 -> 45.8.2
Date: Sat, 19 Dec 2026 17:27:01 +0000
Message-ID: <604736.patch.d600bd352ca6@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/d600bd352ca66d8f6aca9d418d50fd3d01745acd
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219172701.zo-5OSjQxpUcn_crw6nxpN1u6rBrXxDyx_626uHP0jU@z>

- Changelog: https://github.com/electron/electron/releases/tag/v45.8.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.4.1...v45.8.2
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 00584794afda..6cb05e917d13 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -30,11 +30,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "7c228de6adab862187e6c134d5b9da6d887aad3e21c230388ff51cf95c849f0c",
-            "aarch64-linux": "61256e9c154a83232289f2993b85bc279b08080c332f5eeae6da8d6565183c57",
-            "headers": "00xi69gfpgiwg9x10gnbv07fzbvzw6vjmyi124w092cng8pwgr8n",
-            "x86_64-linux": "6d46447609d5ede261ba068ecacca87ed40ae4a8aa6cc50445cd9ea341e260d1"
+            "aarch64-darwin": "1beae47cfd55047e6bdf051d6c2882e4cee2fc3f42a97845875d138efe60d052",
+            "aarch64-linux": "4a3d5441057e8924a455893c7c9d5b99934e5bc47f9a9426fc354bc6b133b843",
+            "headers": "1yvwnbizi1qp7chmqcy9kgbz8b31mxm64wikdq0lwjf01s2d0smq",
+            "x86_64-linux": "5dc9874950d708649de10188755c1e2dcf8d0876fefa0f1d381e5fd5dbdb327c"
         },
-        "version": "45.4.1"
+        "version": "45.8.2"
     }
 }
