From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.346 -> 2.1.347
Date: Tue, 15 Dec 2026 06:39:35 +0000
Message-ID: <602652.patch.a95ed6183b05@nixpkgs.nixlore.dev>
In-Reply-To: <602652@nixpkgs.nixlore.dev>
References: <602652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602652/commits/a95ed6183b0544213d6c035fe16fcd6b5fd3eee1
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
index 8c01fcd99eb0..ea53b07bfa4a 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.346",
+  "version": "2.1.347",
   "manifestSignatureEnforcement": "flag",
-  "commit": "196f1b6ab6d552e5b8ada44585a9356eef47b312",
-  "buildDate": "2026-12-11T14:24:19Z",
+  "commit": "e75e57a3b8cb34ede2e5d10fdf37139a7a05b283",
+  "buildDate": "2026-12-14T08:09:13Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "c9458c623c8ed12e01f97fd75e7bacb5e401a624b7da2ede0c346e44d30541a3",
-      "size": 112413782,
+      "checksum": "c4ec190a8a0307c0c5424f43b307c87c73b557823bfc115c98791170ca160fa1",
+      "size": 115292218,
       "bundle": {
-        "checksum": "afbe75be548f05316313cbb00e09116a3200a9df09e518bea35072b48940b713",
-        "size": 112407432
+        "checksum": "868551ef31b577c9bef60e540e8a5ee0f9ef13dd54b6ed5fe020964ec35fd927",
+        "size": 115295390
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "dd96b243c25703ceb0368a64b1e8f9c97b94c3a0c3f8793c5ed368f12a0ad810",
-      "size": 116651977,
+      "checksum": "1d1d78bc9aeb73894ff3b5bdad62881d50e134db4ccc09a72b446fecad036ee7",
+      "size": 119686965,
       "bundle": {
-        "checksum": "500d28969d9ba24dcf35c8134cedea90dbdf857816d125e1ce814ecad4609bbd",
-        "size": 116660186
+        "checksum": "ba14fac200d8facfe32ed8f7f3eb6192f4a35b204ccd4d3be822c48417318497",
+        "size": 119708839
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "051e9b4128d7d97658950b0a9d0f86d9dafdfa202c2c2cd9442cae1dbbfa9b1a",
-      "size": 121463331
+      "checksum": "a7792592f3c407095f8cc9688b03d409557550914275e3634b29977086727a4a",
+      "size": 124392335
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "1f7663578db0a763a9cc295f4176fdcf9c680c019345f4925a77e35f43a3553e",
-      "size": 122519607
+      "checksum": "48a3a2dc5d2e38468a07bbde2590b043c185aa99a8168c808eb84373208d533e",
+      "size": 125582780
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "fde9af22bee2b59014c304e2a936f4288c146bd21954ee078e1b4144a750f832",
-      "size": 119136494
+      "checksum": "d201032b388ebf1d4771e976e2ac65b6edbb7ac47258a48696afa1f7c79bd016",
+      "size": 120458909
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "bbc51cd7dd8c4333a880b97fa4584108b03ad40cc0d80c1e7e2081f6fab4c584",
-      "size": 120217675
+      "checksum": "8dbc3d1cbbdcea1e7d94366b38f3090c1f4d2fe7673161c603485a91ccce973a",
+      "size": 121530198
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "11d3a543d98f26de39644b3d54f399f49620d27c8b800142194ee341ffb2a90a",
-      "size": 125081535
+      "checksum": "e269f208bade5db17d0f6aa5d4e48db6b1ebba296c8a83904975c56f81911af2",
+      "size": 127577164
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "e2fab50624fdf11da6534a29a1add977d36eb7eb4d6091a4706835f635287d86",
-      "size": 123222871
+      "checksum": "aba59836142d165fc7e3d72cc50ca2651b9faaa0512d6c6408f5bf31d3f49ea9",
+      "size": 124112504
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.310",
       "0.3.311",
       "0.3.312",
       "0.3.314",
@@ -84,7 +83,8 @@
       "0.3.339",
       "0.3.340",
       "0.3.341",
-      "0.3.345"
+      "0.3.345",
+      "0.3.346"
     ],
     "harnessSchema": 1
   }
