From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.345 -> 2.1.346
Date: Mon, 14 Dec 2026 06:41:06 +0000
Message-ID: <602219.patch.9ae1a55119be@nixpkgs.nixlore.dev>
In-Reply-To: <602219@nixpkgs.nixlore.dev>
References: <602219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602219/commits/9ae1a55119be06341e8c0a253b8722afaa259b9c
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 4be0bef0059e..8c01fcd99eb0 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.345",
+  "version": "2.1.346",
   "manifestSignatureEnforcement": "flag",
-  "commit": "7167d16771ed74eb835d477bdd63ccb1682ae2d5",
-  "buildDate": "2026-12-10T17:13:16Z",
+  "commit": "196f1b6ab6d552e5b8ada44585a9356eef47b312",
+  "buildDate": "2026-12-11T14:24:19Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "ed8766181916b8e1ecbcbefc950baf2c579e16c879c253dd9b318aedc662618a",
-      "size": 111789590,
+      "checksum": "c9458c623c8ed12e01f97fd75e7bacb5e401a624b7da2ede0c346e44d30541a3",
+      "size": 112413782,
       "bundle": {
-        "checksum": "e2e7c90ab5e33e385a6e52695f339a3e63273c2f8744299901258f61b3d7296e",
-        "size": 111792091
+        "checksum": "afbe75be548f05316313cbb00e09116a3200a9df09e518bea35072b48940b713",
+        "size": 112407432
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "aee879d4b53bb00ceb89b9fbb18ce769bfe012d5c11d439fc42dcd6692e1f721",
-      "size": 116037905,
+      "checksum": "dd96b243c25703ceb0368a64b1e8f9c97b94c3a0c3f8793c5ed368f12a0ad810",
+      "size": 116651977,
       "bundle": {
-        "checksum": "f7373d06f680815009006a00aac832c0237bec79ea98492a57bbd21dd8989168",
-        "size": 116040395
+        "checksum": "500d28969d9ba24dcf35c8134cedea90dbdf857816d125e1ce814ecad4609bbd",
+        "size": 116660186
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "d93afa15236be5901ac798ba8f4ca13b173cfb00b791386c0dad0146942ef92e",
-      "size": 120815321
+      "checksum": "051e9b4128d7d97658950b0a9d0f86d9dafdfa202c2c2cd9442cae1dbbfa9b1a",
+      "size": 121463331
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "6a14abf06806ea602b4c4d21f876d2c3cb5af0f8e1959b9e53db774283db6e5c",
-      "size": 121911142
+      "checksum": "1f7663578db0a763a9cc295f4176fdcf9c680c019345f4925a77e35f43a3553e",
+      "size": 122519607
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "0f1720231beacd89fdb529d56ec2b61c2a39c021789d60c4879936471a60aff6",
-      "size": 118492452
+      "checksum": "fde9af22bee2b59014c304e2a936f4288c146bd21954ee078e1b4144a750f832",
+      "size": 119136494
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "6d4f6ca9c8939bf4bedb5c03b218b4e51cced88abd36822d6b0847a70cae4f90",
-      "size": 119592282
+      "checksum": "bbc51cd7dd8c4333a880b97fa4584108b03ad40cc0d80c1e7e2081f6fab4c584",
+      "size": 120217675
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "a93061786b48b09eeb048e562cc7605749b0c47dfffbf43ee4e28479e84a84f2",
-      "size": 124502681
+      "checksum": "11d3a543d98f26de39644b3d54f399f49620d27c8b800142194ee341ffb2a90a",
+      "size": 125081535
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "a708a0cb5db18f292103cd146f69340b3064cf1d4b9b0b4dd00854a86b94abc1",
-      "size": 122615804
+      "checksum": "e2fab50624fdf11da6534a29a1add977d36eb7eb4d6091a4706835f635287d86",
+      "size": 123222871
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.309",
       "0.3.310",
       "0.3.311",
       "0.3.312",
@@ -84,7 +83,8 @@
       "0.3.337",
       "0.3.339",
       "0.3.340",
-      "0.3.341"
+      "0.3.341",
+      "0.3.345"
     ],
     "harnessSchema": 1
   }
