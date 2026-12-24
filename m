From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.357 -> 2.1.358
Date: Thu, 24 Dec 2026 12:09:00 +0000
Message-ID: <606884.patch.fd39e33e1976@nixpkgs.nixlore.dev>
In-Reply-To: <606884@nixpkgs.nixlore.dev>
References: <606884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606884/commits/fd39e33e19765aeff91b76a3d63dd05fe52cccf6
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224120900.CiqERTc6KRTo9v5947JcJaypK8DdJQfBxmULtIYK5AU@z>

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 208dd45eb5d0..7ca1d1acd9fb 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,61 @@
 {
-  "version": "2.1.357",
+  "version": "2.1.358",
   "manifestSignatureEnforcement": "flag",
   "rollbackIndex": 1,
-  "commit": "86501ec885b46caf5007600d20226369d945b013",
-  "buildDate": "2026-12-23T01:55:44Z",
+  "commit": "f6d7097ae9a8616c0119112997c410bb12a086dc",
+  "buildDate": "2026-12-24T02:08:49Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "72ff1e8731e95610283ceefb19941c99c0320e1ec3a116b0d273bdf4d33ed70e",
-      "size": 120502360,
+      "checksum": "10d701d71c8f1905ae74e59ce61f726a2a2e728f4759c0d3d8e700e15ea6d817",
+      "size": 120507149,
       "bundle": {
-        "checksum": "72a7498efce8a35ed4c73159f9e06970a9ea59c000cd4bb9b7860fd07b4fe70c",
-        "size": 120506159
+        "checksum": "2e91923ba1d1121e3d2d51415efdacae04d89bfe34b1fc494afc33faa0d62d40",
+        "size": 120508774
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "01bb2c615177de4e1625585603fde718137b5c0aac47a70f030f68a525772b8a",
-      "size": 125074736,
+      "checksum": "44833f3324092a27d7f2b4fe5a3f1103b10dbeaf51fb44650162fefec99537a3",
+      "size": 125083756,
       "bundle": {
-        "checksum": "02877288615504f510e364d7d73ae3f178cf1070e17efa9881103bde7f48a4ae",
-        "size": 125078265
+        "checksum": "25171ae025d220093d6970e600b1f37293d6a29f4fe45bc58587188679589fe6",
+        "size": 125079104
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "5f77998705cb1de090977fa74dfbe68451ff1edd99189f88cf3c6906de1cc6f0",
-      "size": 129614720
+      "checksum": "06b31a022bdd171be6f45e47456ef284a6f0219c697a7ca806373a8c97e5d3fa",
+      "size": 129634243
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "c81b613497998c45b2e87dfb0416a35aefbe0656a7401a05b98d4b108032d2df",
-      "size": 130734397
+      "checksum": "b6c7bb2d1f4e027908d26d995486368c4e28b394a9f2534d3dadfbc1660b3612",
+      "size": 130767065
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "95fa691b09e2340047d77fc0f9f488f3a5c9937e5d7e91c1e0512d4ed9d21398",
-      "size": 125674321
+      "checksum": "94cea2891e78c6f848d6e079d1f3c2a1c32175f7328984e0ec27c46c76a8908f",
+      "size": 125677237
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "f45efeea541d5e8509e1fec373646b054f6d471ff19579d7af800ecbe8587015",
-      "size": 126664265
+      "checksum": "1e544a7523a089a4c2ea45232aca11965814db8e6cea3bbb1fa671529369f36b",
+      "size": 126642573
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "9343713822f8469f9af944080e31451d573cc29d0b1e1a9a647539d7017207a8",
-      "size": 133274340
+      "checksum": "30b9c0b19dc4a4854024b87e50fe206ac40378034c7a3ad314ca9ecabd76183b",
+      "size": 133278016
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "e3995b2a63d01135ada9f94f886e54cfb0b9ea01cb906e0f22f22dcb3ca88cc2",
-      "size": 129383412
+      "checksum": "a4da0f7302725d581a6d6d13dc1e0aa48f92ef8985ac82919cd4a8461f04a1ab",
+      "size": 129393262
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.323",
       "0.3.324",
       "0.3.325",
       "0.3.326",
@@ -85,7 +84,8 @@
       "0.3.353",
       "0.3.354",
       "0.3.355",
-      "0.3.356"
+      "0.3.356",
+      "0.3.357"
     ],
     "harnessSchema": 1
   }
