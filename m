From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.5.0 -> 2.5.2
Date: Wed, 30 Dec 2026 04:34:36 +0000
Message-ID: <609276.patch.e2ecd16080a4@nixpkgs.nixlore.dev>
In-Reply-To: <609276@nixpkgs.nixlore.dev>
References: <609276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609276/commits/e2ecd16080a4ee95262150dba88e3390a98fe0bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   |  4 ++--
 pkgs/by-name/ka/kazumi/package.nix       |  4 ++--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 16 ++++++++--------
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index 37394d451ad5..14c7bdaff82b 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -1,7 +1,7 @@
 {
   "audio_service_mpris": "sha256-g+RP5iCXAyjTLs9xqfFS5Qa+SAMm9alYRuGmoRuEN20=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
-  "media_kit": "sha256-HUcsg1ZoyvLZnybyE+zxZgzxotI2UgxzQM1hhO73PHU=",
-  "media_kit_video": "sha256-HUcsg1ZoyvLZnybyE+zxZgzxotI2UgxzQM1hhO73PHU=",
+  "media_kit": "sha256-k7AwZStkygvknKmvossAKE6OcE20RWzOFbrNuSZCsfs=",
+  "media_kit_video": "sha256-k7AwZStkygvknKmvossAKE6OcE20RWzOFbrNuSZCsfs=",
   "webview_windows": "sha256-B6FHPBj8lb5RLoDfeJuSCuccVFx3VS6/DiiGSwYGS7Q="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index d92976810ef7..4bee4402ebb3 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -25,13 +25,13 @@
 }:
 
 let
-  version = "2.5.0";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-r1HA4suKvd2AnC61WB5ZgI7M+8vk+LGpXK/jY9Aos/c=";
+    hash = "sha256-T3AJgoVGQYWvboN0fHfbSGV6aZaJyEezx06W+B1x+oY=";
   };
 
   echDeps = lib.importJSON ./ech-http-deps.json;
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 9f352281fc1e..d623abb24fca 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -1217,7 +1217,7 @@
       "version": "0.12.20"
     },
     "material_color_utilities": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "material_color_utilities",
         "sha256": "9c337007e82b1889149c82ed242ed1cb24a66044e30979c44912381e9be4c48b",
@@ -1250,8 +1250,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "f8f6cd518b8ae96d1f322dc7a17b2b321b0c2779",
-        "resolved-ref": "f8f6cd518b8ae96d1f322dc7a17b2b321b0c2779",
+        "ref": "733f5d6b87fdec8773bd13b89225cbd54df2ccc3",
+        "resolved-ref": "733f5d6b87fdec8773bd13b89225cbd54df2ccc3",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1261,8 +1261,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "f8f6cd518b8ae96d1f322dc7a17b2b321b0c2779",
-        "resolved-ref": "f8f6cd518b8ae96d1f322dc7a17b2b321b0c2779",
+        "ref": "733f5d6b87fdec8773bd13b89225cbd54df2ccc3",
+        "resolved-ref": "733f5d6b87fdec8773bd13b89225cbd54df2ccc3",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2328,11 +2328,11 @@
       "dependency": "direct main",
       "description": {
         "name": "webkit_webview",
-        "sha256": "b7308a640eaf6f761189bf689eb857b7e01fc8735704ff58b8ec7ef02559e71d",
+        "sha256": "fa3770813b55e984d3d68f6442a9b7356b2e621e9a00ea5c1d6128d1122c66e9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.0"
+      "version": "0.1.2"
     },
     "webview_windows": {
       "dependency": "direct main",
@@ -2428,6 +2428,6 @@
   },
   "sdks": {
     "dart": ">=3.13.0-0 <4.0.0",
-    "flutter": ">=3.50.3"
+    "flutter": ">=3.50.4"
   }
 }
