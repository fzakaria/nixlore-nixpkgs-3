From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk: 27.0 -> 27.3
Date: Mon, 28 Dec 2026 14:56:58 +0000
Message-ID: <608523.patch.d146446868a5@nixpkgs.nixlore.dev>
In-Reply-To: <608523@nixpkgs.nixlore.dev>
References: <608523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608523/commits/d146446868a5afa785b65a91b6161f53ad9239e7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://developer.apple.com/documentation/macos-release-notes/macos-27_2-release-notes
https://developer.apple.com/documentation/macos-release-notes/macos-27_3-release-notes
---
 pkgs/by-name/ap/apple-sdk/metadata/versions.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apple-sdk/metadata/versions.json b/pkgs/by-name/ap/apple-sdk/metadata/versions.json
index d589cc6940cf..ba33b7bbe737 100644
--- a/pkgs/by-name/ap/apple-sdk/metadata/versions.json
+++ b/pkgs/by-name/ap/apple-sdk/metadata/versions.json
@@ -25,10 +25,10 @@
   },
   "27": {
     "urls": [
-      "https://swcdn.apple.com/content/downloads/58/48/082-83364-A_KCEBOO2NJS/0d2rj4y5ucjlkgcvqt6f6a4pergug5tu2b/CLTools_macOSNMOS_SDK.pkg",
-      "https://web.archive.org/web/20260910221111/https://swcdn.apple.com/content/downloads/58/48/082-83364-A_KCEBOO2NJS/0d2rj4y5ucjlkgcvqt6f6a4pergug5tu2b/CLTools_macOSNMOS_SDK.pkg"
+      "https://swcdn.apple.com/content/downloads/08/36/142-28105-A_F0FG4R1Z8A/izhlhjech0hbdntjjczgxtbxekul3hbw4l/CLTools_macOSNMOS_SDK.pkg",
+      "https://web.archive.org/web/20261214185929/https://swcdn.apple.com/content/downloads/08/36/142-28105-A_F0FG4R1Z8A/izhlhjech0hbdntjjczgxtbxekul3hbw4l/CLTools_macOSNMOS_SDK.pkg"
     ],
-    "version": "27.0",
-    "hash": "sha256-qTDE8wu3pfk21WtgboKHYH/MiJnC8gKpDeMyrRJZaP8="
+    "version": "27.3",
+    "hash": "sha256-QR/tpY4+ARpC+v3IA5UTrZlUIb3hI6yLjwTNSm18S5A="
   }
 }
