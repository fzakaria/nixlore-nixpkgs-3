From: "Grische" <github@grische.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.354 -> 2.1.355
Date: Tue, 22 Dec 2026 10:22:46 +0000
Message-ID: <605939.patch.35b3a72de459@nixpkgs.nixlore.dev>
In-Reply-To: <605939@nixpkgs.nixlore.dev>
References: <605939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605939/commits/35b3a72de4590bbf38c48cea744c8bbc211d2b8f
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude:claude-sonnet-5-5
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 8c3060adf282..105a50d43185 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,61 @@
 {
-  "version": "2.1.354",
+  "version": "2.1.355",
   "manifestSignatureEnforcement": "flag",
   "rollbackIndex": 1,
-  "commit": "953b9dcc1f3e9f855ae1ace54305cac95e733823",
-  "buildDate": "2026-12-21T04:16:01Z",
+  "commit": "19164ba72eec79de40fc30ae8e6ecc23bb2584a9",
+  "buildDate": "2026-12-22T02:56:24Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "a1b0784bb7e33f44664f9d5017838ccd266b2d63264b9087eb4b24e790a58ec0",
-      "size": 120487646,
+      "checksum": "ab57703c66f6da53767aba34309ba69dea142dcc1a39bd4845878ec6db94b026",
+      "size": 120472894,
       "bundle": {
-        "checksum": "b8afcb8ba8716f0b7a743747088b3715735c8fbff08da877e0b441d30d606db7",
-        "size": 120487424
+        "checksum": "ade3ec381d7fc6af66345d12a76290387ad6dce70c29850d60c6a83cf4a141a6",
+        "size": 120486604
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "286138e9a6566233e8cae934e310bc314535e6dcc281d18397daf6a55b609ee9",
-      "size": 125044509,
+      "checksum": "8e0dad10ec0077a812886ea72a9f563617185e55238de5e0fbf27f16391662fe",
+      "size": 125047285,
       "bundle": {
-        "checksum": "e9252094c5327342be74e1919fc117a1356b27fcfde7285e7babc87876f9048d",
-        "size": 125037605
+        "checksum": "50232f6a54c999da4eb15d2753a6d2cfeb1422f18d9d3d254a0f1bc2cd4424d6",
+        "size": 125039439
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "c7b5fbd26effa3ae3de5dfd302e590cba4e4fc334869b5010550899d2440512c",
-      "size": 129609680
+      "checksum": "95a32606169178802aeb6196df14ba3b79dab9ce77c7d10e7ca36f8dbe2ee869",
+      "size": 129610919
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "0c55b4b22dc71e21a9083c3850a413c9659d820ef7fd56dd3faaacd463317b3b",
-      "size": 130706259
+      "checksum": "e0e4c62c5d9c9ae6b8c66104ab3dedca89d8b702fddd21a219a44e4a57a18426",
+      "size": 130720506
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "5b08dd6159e06a04c3ad7e0c88deac5ca90550e41412907537dc294d153fe27f",
-      "size": 125620632
+      "checksum": "801ebc49b0d3a9276cd99f8fb514ac57af88b9acc8afdfe6007ec5084ee4b9fb",
+      "size": 125623885
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "933553374d10b91c6095fc7fa001e1e0abd4f81d6e6ad31bd6703aca84d9ccbb",
-      "size": 126649561
+      "checksum": "34fca3199647e76a253f8bd43f202f44800f16feb5fba9cc29bf476a31ccad38",
+      "size": 126618465
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "3c0bcad9fa80dc5c31343815bd265e524e1b0e1287d127e1da342611ee663047",
-      "size": 133244463
+      "checksum": "3a052a0fad0ab96eb6e6447c5e5aaf40cd1b8b49e8af8a3ff3959257e4c60430",
+      "size": 133249737
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "01b2e3996cbf6a8eff42b12b9ff101c4320ff335d49599953bf9ac25d0d659ca",
-      "size": 129355723
+      "checksum": "081c14f6eb49fed54533bc2b1543a2094d8e9f721d8c05c825772101ae0b193a",
+      "size": 129354086
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.319",
       "0.3.321",
       "0.3.322",
       "0.3.323",
@@ -85,7 +84,8 @@
       "0.3.350",
       "0.3.351",
       "0.3.352",
-      "0.3.353"
+      "0.3.353",
+      "0.3.354"
     ],
     "harnessSchema": 1
   }
