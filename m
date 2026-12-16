From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.347 -> 2.1.348
Date: Wed, 16 Dec 2026 01:48:38 +0000
Message-ID: <603024.patch.57b780878398@nixpkgs.nixlore.dev>
In-Reply-To: <603024@nixpkgs.nixlore.dev>
References: <603024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603024/commits/57b780878398d0a65879f1be39e3f55f85639677
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index ea53b07bfa4a..d34b49179af4 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.347",
+  "version": "2.1.348",
   "manifestSignatureEnforcement": "flag",
-  "commit": "e75e57a3b8cb34ede2e5d10fdf37139a7a05b283",
-  "buildDate": "2026-12-14T08:09:13Z",
+  "commit": "e8a32e25ef370755723875a64d0e9df27b102102",
+  "buildDate": "2026-12-15T05:07:27Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "c4ec190a8a0307c0c5424f43b307c87c73b557823bfc115c98791170ca160fa1",
-      "size": 115292218,
+      "checksum": "06e23f44928497e18570fab70873ab4f52f3ff7344cc3f19002d18dfac319b8c",
+      "size": 116026182,
       "bundle": {
-        "checksum": "868551ef31b577c9bef60e540e8a5ee0f9ef13dd54b6ed5fe020964ec35fd927",
-        "size": 115295390
+        "checksum": "bfb4dc495c2b6ef66b8ef3761d21cd1e52fbf9dcbc7713ba635f2c186ecabbd3",
+        "size": 116022499
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "1d1d78bc9aeb73894ff3b5bdad62881d50e134db4ccc09a72b446fecad036ee7",
-      "size": 119686965,
+      "checksum": "a799966f5456222d83f5e01946d69cb2267deef96525d50c0d2cd452f3995c86",
+      "size": 120583479,
       "bundle": {
-        "checksum": "ba14fac200d8facfe32ed8f7f3eb6192f4a35b204ccd4d3be822c48417318497",
-        "size": 119708839
+        "checksum": "75a73c35bc322bfeeea32876ae190b95a4771172a6caa9eacddf436eff3b7d7f",
+        "size": 120582923
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "a7792592f3c407095f8cc9688b03d409557550914275e3634b29977086727a4a",
-      "size": 124392335
+      "checksum": "becd4eb79e3cf65d577c91cab45a61a590cccee9a3f3b8ca347abaea1a3fb6d2",
+      "size": 125141244
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "48a3a2dc5d2e38468a07bbde2590b043c185aa99a8168c808eb84373208d533e",
-      "size": 125582780
+      "checksum": "c6fed7cb54db2fa631dda18c49fafbbc0bac80aaec97393d909357e9879c03f9",
+      "size": 126317816
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "d201032b388ebf1d4771e976e2ac65b6edbb7ac47258a48696afa1f7c79bd016",
-      "size": 120458909
+      "checksum": "962a0bc75c68d0793ecf3483d7db544ace93f3984833d96ef9d07ea0e811a758",
+      "size": 121181426
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "8dbc3d1cbbdcea1e7d94366b38f3090c1f4d2fe7673161c603485a91ccce973a",
-      "size": 121530198
+      "checksum": "171aa6f862a56c0c895f3071e7d64d82894ab681a3e279b72c41cc85de88c3c0",
+      "size": 122248199
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "e269f208bade5db17d0f6aa5d4e48db6b1ebba296c8a83904975c56f81911af2",
-      "size": 127577164
+      "checksum": "da2f123c7c617fe010bba5a78a0e37301b5616429e8e0ebca85a00dd54381d41",
+      "size": 128305850
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "aba59836142d165fc7e3d72cc50ca2651b9faaa0512d6c6408f5bf31d3f49ea9",
-      "size": 124112504
+      "checksum": "30ed6effd2a155566066408f1d19213f65ac9c5a60d47ca91c7e1e976df81f22",
+      "size": 124847486
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.311",
       "0.3.312",
       "0.3.314",
       "0.3.315",
@@ -84,7 +83,8 @@
       "0.3.340",
       "0.3.341",
       "0.3.345",
-      "0.3.346"
+      "0.3.346",
+      "0.3.347"
     ],
     "harnessSchema": 1
   }
