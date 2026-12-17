From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.347 -> 2.1.351
Date: Thu, 17 Dec 2026 06:43:36 +0000
Message-ID: <603529.patch.9d8e513b3996@nixpkgs.nixlore.dev>
In-Reply-To: <603529@nixpkgs.nixlore.dev>
References: <603529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603529/commits/9d8e513b3996cd0f56ff00453df3b55e3042904d
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 56 +++++++++----------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index ea53b07bfa4a..28e8aec392d7 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,64 +1,60 @@
 {
-  "version": "2.1.347",
+  "version": "2.1.351",
   "manifestSignatureEnforcement": "flag",
-  "commit": "e75e57a3b8cb34ede2e5d10fdf37139a7a05b283",
-  "buildDate": "2026-12-14T08:09:13Z",
+  "commit": "f1393792ba7448b6d19914a4a7360999ce2d9e84",
+  "buildDate": "2026-12-16T22:00:03Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "c4ec190a8a0307c0c5424f43b307c87c73b557823bfc115c98791170ca160fa1",
-      "size": 115292218,
+      "checksum": "b13c2a56cafaaa49e341729f5590af1389614e0c08c974a73f07093b3afda39b",
+      "size": 116804859,
       "bundle": {
-        "checksum": "868551ef31b577c9bef60e540e8a5ee0f9ef13dd54b6ed5fe020964ec35fd927",
-        "size": 115295390
+        "checksum": "f4f43b9b4fde3b0f158e763cda26e73e48d775f5b80f674956a6e4a17170d4fe",
+        "size": 116797370
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "1d1d78bc9aeb73894ff3b5bdad62881d50e134db4ccc09a72b446fecad036ee7",
-      "size": 119686965,
+      "checksum": "00e802b1f12125fa703eef4b1edd8abc4c1ef3466a0f5350bbb64b3b168d04db",
+      "size": 121353448,
       "bundle": {
-        "checksum": "ba14fac200d8facfe32ed8f7f3eb6192f4a35b204ccd4d3be822c48417318497",
-        "size": 119708839
+        "checksum": "c84ac0d855447cfc1022290ee664d5f001891407a0d6575952ea15173e19a21f",
+        "size": 121362862
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "a7792592f3c407095f8cc9688b03d409557550914275e3634b29977086727a4a",
-      "size": 124392335
+      "checksum": "152da5e7090517c7c63e65116597fa5f60b4f7f51a02a2372c9725b19e8af753",
+      "size": 125883749
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "48a3a2dc5d2e38468a07bbde2590b043c185aa99a8168c808eb84373208d533e",
-      "size": 125582780
+      "checksum": "bd7fa666e497eee61ba934dba1135d0b625cd65eb668d77c81707cd910d41ed8",
+      "size": 127070987
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "d201032b388ebf1d4771e976e2ac65b6edbb7ac47258a48696afa1f7c79bd016",
-      "size": 120458909
+      "checksum": "502e19df872d810495786e1a657578ecae1bd2b195464450561cd5d5990f9dc9",
+      "size": 121988072
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "8dbc3d1cbbdcea1e7d94366b38f3090c1f4d2fe7673161c603485a91ccce973a",
-      "size": 121530198
+      "checksum": "896e356a088ced33c9e1061b41a5cb99e3db4def92d9f10462e61593b9b62a3c",
+      "size": 122995528
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "e269f208bade5db17d0f6aa5d4e48db6b1ebba296c8a83904975c56f81911af2",
-      "size": 127577164
+      "checksum": "bf1cc5f9bdea802bd130fac5da7617462148f7d00d0909891b286be8338471a4",
+      "size": 129597749
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "aba59836142d165fc7e3d72cc50ca2651b9faaa0512d6c6408f5bf31d3f49ea9",
-      "size": 124112504
+      "checksum": "a1a78c45f7d870fe623abb24846e0e3cf7de53950f6e2def0e24435c5611b865",
+      "size": 125622307
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.311",
-      "0.3.312",
-      "0.3.314",
-      "0.3.315",
       "0.3.316",
       "0.3.317",
       "0.3.318",
@@ -84,7 +80,11 @@
       "0.3.340",
       "0.3.341",
       "0.3.345",
-      "0.3.346"
+      "0.3.346",
+      "0.3.347",
+      "0.3.348",
+      "0.3.349",
+      "0.3.350"
     ],
     "harnessSchema": 1
   }
