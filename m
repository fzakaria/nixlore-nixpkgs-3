From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/52] helixnotes: 1.3.9 -> 1.4.0
Date: Sun, 04 Oct 2026 18:44:21 +0000
Message-ID: <570239.patch.f751f4df55d2@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/f751f4df55d26c38cfbb80a7a706caa3bc3ec4db
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helixnotes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helixnotes/package.nix b/pkgs/by-name/he/helixnotes/package.nix
index d07a35c51e7a..ed361920f24c 100644
--- a/pkgs/by-name/he/helixnotes/package.nix
+++ b/pkgs/by-name/he/helixnotes/package.nix
@@ -18,17 +18,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "helixnotes";
-  version = "1.3.9";
+  version = "1.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitLab {
     owner = "ArkHost";
     repo = "HelixNotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-phhxkCJ/ChzDiclSW/opo8pzP3nKx3Z2Y67brffF6Lk=";
+    hash = "sha256-HTsYAIFbRCDnjZugZlBJIeELc01wBVNHv3yENdFENuw=";
   };
 
-  cargoHash = "sha256-lq7TXsKlhqwfh6q3sWk64aHY4bXmOSTDx0mop7tb7c4=";
+  cargoHash = "sha256-vPBJ1caOhnMLKGYkAL50UlG6JA6aZnLSZE/W0TJjPr4=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
