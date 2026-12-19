From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] electron-chromedriver_43: 43.8.12 -> 43.10.1
Date: Sat, 19 Dec 2026 17:26:57 +0000
Message-ID: <604736.patch.fe7b393f966d@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/fe7b393f966db4556bb0085d66deca0582b2d006
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219172657.3y01jXRk2eRqRNruKdv8dtzQmTiTyvgglPdNQakdY5s@z>

- Changelog: https://github.com/electron/electron/releases/tag/v43.10.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.12...v43.10.1
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index ea0e7792fec6..b96346908f8e 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -11,13 +11,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "a9817b6b1bce10815f9992a8aefffcf078bc8697961cd242d64043e15d632f0a",
-            "aarch64-linux": "0a4ef4c5db8dce629087c28e0746fecd3cc6502ef837590bd6be45c217ef32a6",
-            "armv7l-linux": "20fd6a053d758cd401eff3b36d51ff25aa956c1298e98d7e69d6e8e720adcfc4",
-            "headers": "0l9b3mbr75y5vk6sr6czir26qz3vh2avrhjhmqxqrwfbifvvd16a",
-            "x86_64-linux": "7a8fe807de110d18bbde8dbd16810eb34cd40d22e8535002b079c1abff4ed56f"
+            "aarch64-darwin": "b99ec4be5b04f2e5573ed63ab2990455ab86c07a3a6ddf6666714490f3c44f2f",
+            "aarch64-linux": "87757d4bc8a7d44619605a20495887630a5c3dad9fd48fd51e5e84765d30ab1d",
+            "armv7l-linux": "7b52c83ff03ee27e0fe2458b24cd19c69f75970c4650198458334f8d1b22195f",
+            "headers": "1r5pnviysxiijjnm2sis92f3v9gn6a33p42in8c754hmx3kvjqvq",
+            "x86_64-linux": "09f0aa5caeadd54399fad3297679ab3432686298cb10e5cf6e573a607b1dcb12"
         },
-        "version": "43.8.12"
+        "version": "43.10.1"
     },
     "44": {
         "hashes": {
