From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] chatgpt: 26.1215.41732 -> 26.1218.51550
Date: Thu, 24 Dec 2026 09:42:29 +0000
Message-ID: <606832.patch.cf1c91df3967@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/cf1c91df3967407322aad401daa1cba9072d7015
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5369b9f1ebd7ddd79a09b1ee35615c3a57b2fa9e)
---
 pkgs/by-name/ch/chatgpt/source.json | 30 ++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index 2198d6dd675d..cd62e4dd420b 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,36 +1,36 @@
 {
   "aarch64-darwin": {
-    "version": "26.1215.41732",
+    "version": "26.1218.51550",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1215.41732.zip",
-      "hash": "sha256-oq/LKDzYQe1wl5Zkud59EU9i9w2SAHb3zUR/v8wStqg="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1218.51550.zip",
+      "hash": "sha256-yNrBLtT8K/uMuMTP/eYGkinxoecOw9b1UK/WIdwTKZs="
     }
   },
   "aarch64-linux": {
-    "version": "26.1215.41732",
+    "version": "26.1218.51550",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1215.41732_arm64.deb",
-      "hash": "sha256-q6bTpH6FBIQuGn/6QVZIvFEcUK6B7At4Tx++yNQqHJM="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1218.51550_arm64.deb",
+      "hash": "sha256-te63elVq6DvFc+Ghx1bfHkoSbo0eNKuXd2iKXi7r7CY="
     },
     "primaryRuntime": {
-      "version": "26.1218.11356",
+      "version": "26.1221.11919",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1218.11356/codex-primary-runtime-linux-arm64-26.1218.11356.tar.xz",
-        "hash": "sha256-AmYlzZM/in48UQwaJoXHrOmdkkFUFMizbXvjyNT1TCM="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1221.11919/codex-primary-runtime-linux-arm64-26.1221.11919.tar.xz",
+        "hash": "sha256-DtIzTxAw7Cabcy4aEAL3Tzxd5CQbsMaMK/fTe6CWUvk="
       }
     }
   },
   "x86_64-linux": {
-    "version": "26.1215.41732",
+    "version": "26.1218.51550",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1215.41732_amd64.deb",
-      "hash": "sha256-NfSQx8zEgijzQHjR8iYUnNdoswbCAV2OBTixEQEEG6E="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1218.51550_amd64.deb",
+      "hash": "sha256-yyNjmfhOfHH1UHvzxfG+vtXh0j5pyUH/0zaJmgBEQgE="
     },
     "primaryRuntime": {
-      "version": "26.1218.11356",
+      "version": "26.1221.11919",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1218.11356/codex-primary-runtime-linux-x64-26.1218.11356.tar.xz",
-        "hash": "sha256-5Utg5FAYXKoP1S/QwXGmOD3fQfqfjy/FM33O2DNtnVE="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1221.11919/codex-primary-runtime-linux-x64-26.1221.11919.tar.xz",
+        "hash": "sha256-P8p214mAn7wbeQcVRMbvj8LLUZkVUV20roSj4BuyUak="
       }
     }
   }
