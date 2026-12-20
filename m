From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: 26.1215.22330 -> 26.1215.41732
Date: Sun, 20 Dec 2026 07:11:55 +0000
Message-ID: <604956.patch.f568546ae999@nixpkgs.nixlore.dev>
In-Reply-To: <604956@nixpkgs.nixlore.dev>
References: <604956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604956/commits/f568546ae9992d35f68af9ae3e0dda7a07cbee25
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e7bd1be9878443c0c983f6d3d313ea4df27e05c)
---
 pkgs/by-name/ch/chatgpt/source.json | 30 ++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index 4ea25a6b4467..2198d6dd675d 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,36 +1,36 @@
 {
   "aarch64-darwin": {
-    "version": "26.1215.22330",
+    "version": "26.1215.41732",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1215.22330.zip",
-      "hash": "sha256-cMzRb6IT4LCJplRv5KwenZ1UhW/LcKI5+3R/BXsxsfw="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1215.41732.zip",
+      "hash": "sha256-oq/LKDzYQe1wl5Zkud59EU9i9w2SAHb3zUR/v8wStqg="
     }
   },
   "aarch64-linux": {
-    "version": "26.1215.22330",
+    "version": "26.1215.41732",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1215.22330_arm64.deb",
-      "hash": "sha256-KiFMTrSehNRYwtuEgn01WxpbKRJpjTIfKYKIxN5eOjU="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1215.41732_arm64.deb",
+      "hash": "sha256-q6bTpH6FBIQuGn/6QVZIvFEcUK6B7At4Tx++yNQqHJM="
     },
     "primaryRuntime": {
-      "version": "26.1216.11921",
+      "version": "26.1218.11356",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1216.11921/codex-primary-runtime-linux-arm64-26.1216.11921.tar.xz",
-        "hash": "sha256-mD/Vh1jZoDkzENbz+FxkaloW+IYWmZBKOR+XdUJk1Xc="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1218.11356/codex-primary-runtime-linux-arm64-26.1218.11356.tar.xz",
+        "hash": "sha256-AmYlzZM/in48UQwaJoXHrOmdkkFUFMizbXvjyNT1TCM="
       }
     }
   },
   "x86_64-linux": {
-    "version": "26.1215.22330",
+    "version": "26.1215.41732",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1215.22330_amd64.deb",
-      "hash": "sha256-aMnWBsykpelhtG+QFOJnUBK4+hPXPRV2HXGE2xJeFJo="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1215.41732_amd64.deb",
+      "hash": "sha256-NfSQx8zEgijzQHjR8iYUnNdoswbCAV2OBTixEQEEG6E="
     },
     "primaryRuntime": {
-      "version": "26.1216.11921",
+      "version": "26.1218.11356",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1216.11921/codex-primary-runtime-linux-x64-26.1216.11921.tar.xz",
-        "hash": "sha256-T7nNJeUXJJ3bG9oSlNGOuW041/e7e2umUuZBrBDvrOA="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1218.11356/codex-primary-runtime-linux-x64-26.1218.11356.tar.xz",
+        "hash": "sha256-5Utg5FAYXKoP1S/QwXGmOD3fQfqfjy/FM33O2DNtnVE="
       }
     }
   }
