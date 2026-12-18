From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/92] chatgpt: 26.1209.32027 -> 26.1212.41233
Date: Fri, 18 Dec 2026 20:42:44 +0000
Message-ID: <604396.patch.a6010a9cc6d0@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/a6010a9cc6d0c797cf43c55c531d1745aace8529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://learn.chatgpt.com/docs/changelog?type=codex-app
(cherry picked from commit 5879b435107172e1381ae30d7051e584dc7bd4ab)
---
 pkgs/by-name/ch/chatgpt/source.json | 30 ++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index 44490279edfb..e2028ce2c1be 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,36 +1,36 @@
 {
   "aarch64-darwin": {
-    "version": "26.1209.32027",
+    "version": "26.1212.41233",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1209.32027.zip",
-      "hash": "sha256-iVOyQiVXu5ty2BdLfIR1u7PTYma4i9FCF4ts3+O1wpw="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1212.41233.zip",
+      "hash": "sha256-4UiHeWhGHmcwDkl19BK7+cSPoYsBEKtXuqcS153Ss/E="
     }
   },
   "aarch64-linux": {
-    "version": "26.1209.32027",
+    "version": "26.1212.41233",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1209.32027_arm64.deb",
-      "hash": "sha256-IwLN6BFPzPVkx0gH7i+57fP3I/6VQB8u6KcXjBeYmBs="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1212.41233_arm64.deb",
+      "hash": "sha256-XCWtXo9k3n59UoBHM5UAAvKiohPnTauxXM4ch9P9RJI="
     },
     "primaryRuntime": {
-      "version": "26.1210.11222",
+      "version": "26.1215.10338",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1210.11222/codex-primary-runtime-linux-arm64-26.1210.11222.tar.xz",
-        "hash": "sha256-3xX44CUPqA4P2y4DvbOcF//nYuuyM9Vm07ZL991B7qs="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1215.10338/codex-primary-runtime-linux-arm64-26.1215.10338.tar.xz",
+        "hash": "sha256-55QN2zaH9RweDmiojrj5HGPUv//bPitVviLnDr8H4ck="
       }
     }
   },
   "x86_64-linux": {
-    "version": "26.1209.32027",
+    "version": "26.1212.41233",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1209.32027_amd64.deb",
-      "hash": "sha256-g11ucJ+moXHLZvdMSyBMCAUFOdydc5Y/MM2eHLT3U2E="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1212.41233_amd64.deb",
+      "hash": "sha256-ByWUQwBvyx174Syd5pEobF6TBC9LS9gu3mrTsy6sj/4="
     },
     "primaryRuntime": {
-      "version": "26.1210.11222",
+      "version": "26.1215.10338",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1210.11222/codex-primary-runtime-linux-x64-26.1210.11222.tar.xz",
-        "hash": "sha256-89wvE9QvJOpdH3S4yk/lWYxATr7wPZTp9wFsNIeSVYM="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1215.10338/codex-primary-runtime-linux-x64-26.1215.10338.tar.xz",
+        "hash": "sha256-Tw75zVKJzASVs6bEl1zGsxKonwlLAlDemxiL4mxD00Q="
       }
     }
   }
