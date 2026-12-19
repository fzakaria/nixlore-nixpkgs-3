From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] dux-files: 2.2.0 -> 2.2.1
Date: Sat, 19 Dec 2026 09:54:37 +0000
Message-ID: <604588.patch.2597d3236d55@nixpkgs.nixlore.dev>
In-Reply-To: <604588@nixpkgs.nixlore.dev>
References: <604588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604588/commits/2597d3236d5584fdc6c71a71f131fc51165924c8
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-files/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-files/package.nix b/pkgs/by-name/du/dux-files/package.nix
index baa7d2a7cec4..54810a98a941 100644
--- a/pkgs/by-name/du/dux-files/package.nix
+++ b/pkgs/by-name/du/dux-files/package.nix
@@ -16,7 +16,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-files";
-  version = "2.2.0";
+  version = "2.2.1";
 
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ buildGo127Module (finalAttrs: {
     repo = "dux-files";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-L6FXJPwHPGaQvRmufXK+ubwEkV1GGVzI7UYl/C92hGM=";
+    hash = "sha256-i6M2LOhgk+LsdatM59lsLtDefkV/7pbEXrsuE/mWew8=";
   };
 
   modRoot = "core";
